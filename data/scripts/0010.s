; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xAA1C, 0xAAFC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xE, 0, 0
    flag_goto_47           L0068, 0x4B8, 1
    flag_goto_47           L0068, 0x521, 0
    op41                   8
L0068:
    flag_goto_47           L0080, 0x522, 1
    op41                   8
L0080:
    flag_goto_47           L00B8, 0x451, 1
    flag_goto_47           L00B8, 0x525, 1
    flag_goto_47           L00B8, 0x526, 0
    op41                   -1
L00B8:
    op69                   L7974
    flag_goto_47           L00D8, 0x68, 1
    call_6                 L46F4
L00D8:
    flag_goto_47           L0110, 0x44F, 1
    flag_goto_47           L0110, 0x4B7, 1
    flag_goto_47           L0110, 0x4B8, 0
    call_6                 L03F0
L0110:
    flag_goto_47           L0148, 0x451, 1
    flag_goto_47           L0148, 0x521, 1
    flag_goto_47           L0148, 0x522, 0
    call_6                 L3288
L0148:
    flag_goto_47           L0180, 0x451, 1
    flag_goto_47           L0180, 0x525, 1
    flag_goto_47           L0180, 0x526, 0
    call_6                 L4D3C
L0180:
    flag_goto_47           L0198, 0x77, 1
    call_6                 L5294
L0198:
    call_6                 L034C
    call_6                 L01C8
    op54                   4, 0, 0
    call_6                 L7B18
    goto_10                L78AC
L01C8:
    flag_goto_47           L0208, 0x4B8, 1
    actor_spawn_53         0x65, L58FC, 0x12, 0x1A2, 3, 1, 7, 2, 0, 0, 0
L0208:
    flag_goto_47           L0268, 0x44F, 1
    flag_goto_47           L0268, 0x4B8, 1
    flag_goto_47           L0268, 0x4C0, 0
    actor_spawn_53         0x72, LAA18, 0x16, 0x268, 1, 1, 7, 2, 0, 0, 0
L0268:
    flag_goto_47           L02C8, 0x44F, 1
    flag_goto_47           L02C8, 0x4B8, 1
    flag_goto_47           L02C8, 0x4C0, 0
    actor_spawn_53         0x6B, L657C, 0x15, 0x1A4, 1, 1, 7, 2, 0, 0, 0
L02C8:
    flag_goto_47           L0308, 0x521, 1
    actor_spawn_53         0x76, L66A0, 0x13, 0x183, 1, 1, 7, 2, 0, 0, 0
L0308:
    flag_goto_47           L0348, 0x521, 1
    actor_spawn_53         0x77, L6D30, 0x14, 0x184, 5, 1, 7, 2, 0, 0, 0
L0348:
    ret_7
L034C:
    op52                   0, L73C0, 3, 0
    op52                   1, L7854, 1, 0
    op52                   2, L7880, 1, 0
    op52                   3, L49E8, 3, 0
    op52                   4, L0948, 1, 0
    op52                   5, L3A60, 1, 0
    op52                   6, L3F3C, 1, 0
    op52                   7, L4418, 1, 0
    ret_7
L03F0:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_spawn_53         0x66, 0, 0xA, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_spawn_53         0x6B, 0, 0xB, 0x1A4, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    flag_set_45            0x4B8
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op19                   0, 0
    spawn_slot_22          0, L5624
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         0x1E
    op41                   8
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op138
    op19                   0, 1
    wait_frames_11         0x78
    op26                   0
    actor_set_frame_79     8, 0x2F, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x1BC
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x1BD
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         0xA, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x1BE
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x1BF
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
    ret_7
L0948:
    flag_goto_47           L09A4, 0x44F, 1
    flag_goto_47           L09A4, 0x4C8, 1
    flag_goto_47           L09A4, 0x4C9, 0
    op133                  5, 2, -1
    if_var_goto_21         L09A4, 0x4002, 3
    set_handler_55         L0A60
    run_handler_56
L09A4:
    flag_goto_47           L0A00, 0x450, 1
    flag_goto_47           L0A00, 0x4E9, 1
    flag_goto_47           L0A00, 0x4EA, 0
    op133                  5, 2, -1
    if_var_goto_21         L0A00, 0x4002, 8
    set_handler_55         L21D0
    run_handler_56
L0A00:
    flag_goto_47           L0A5C, 0x451, 1
    flag_goto_47           L0A5C, 0x529, 1
    flag_goto_47           L0A5C, 0x52A, 0
    op133                  5, 2, -1
    if_var_goto_21         L0A5C, 0x4002, 0xC
    set_handler_55         L29A8
    run_handler_56
L0A5C:
    exit_0
L0A60:
    flag_set_45            0x4C9
    flag_set_45            0x91A
    flag_clear_46          0x44F
    flag_set_45            0x450
    flag_clear_46          0xC0
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x73, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    sound_play_43          0x77
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_look_at_74      8, 0, 0, 0x8000, 0
    wait_camera_73         0
    op71                   8, 0
    sound_play_43          0x2787
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_spawn_53         0x68, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_spawn_53         0x72, 0, 0xB, 0x1A4, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xB, 0
    actor_place_77         0xB, -1, 0x6D, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 1, 0
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2BC
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2BD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2BE
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2BF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2C0
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 0xC, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xC, 0
    actor_place_77         0xC, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2C1
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xB, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2C2
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   0xC, 2, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2C3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2C4
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    op81                   8, 1, 0
    op81                   9, 1, 0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2C5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2C6
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0xF
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xB, 0
    op82                   0xC, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xC, 3, 5, 0
    sound_play_43          0x78
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_look_at_74      8, 0, 0, 0x8000, 0
    wait_camera_73         0
    op71                   8, 0
    sound_play_43          0x2788
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2C7
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_place_77         0xB, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xC, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2C8
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    op81                   0xC, 1, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0xF
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xB, 0
    actor_place_77         0xC, -1, 0x6D, 0x1000, 0
    actor_place_77         0xB, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 5, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_pose_114     0xC, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2C9
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xC, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2CA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2CB
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2CC
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2CD
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2CE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2CF
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2D0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2D1
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2D2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xC, 1, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0x3C
    op81                   0xC, 1, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0x3C
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xC, 1, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2D3
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2D4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    actor_place_77         0xB, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    op83                   0xB, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0xC, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xD, 0, 0
    ret_7
L21D0:
    flag_set_45            0x4EA
    flag_clear_46          0x450
    flag_set_45            0x451
    op117                  2
    op118                  0xC
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x73, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_set_pose_114     8, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 0xB, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 7, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xB, 0
    actor_place_77         0xB, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3AF
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xB, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x68, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B0
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3B1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B2
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3B3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B4
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3B5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B6
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3B7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B8
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         8, -1, 0x72, 0x1000, 0
    wait_frames_11         0x78
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xD, 0, 0
    ret_7
L29A8:
    flag_set_45            0x52A
    flag_clear_46          0x451
    flag_set_45            0x452
    op118                  0x17
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x73, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 9, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 7, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     9, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x616
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    actor_place_77         9, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x617
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    camera_set_72          0x102, 0x90, 0x1000, 0
    wait_camera_73         0
    op81                   0x13, 0, 0
    op81                   0x14, 0, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    op82                   0x14, 0
    actor_place_77         0x13, -1, 0x7A, 0x1000, 0
    actor_place_77         0x14, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0x13, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x13, -1, 0x74, 0x1000, 0
    actor_place_77         0x14, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0x13, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x13, 1, 3, 0
    actor_set_pose_114     0x14, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x184, 0x618
    textbox_close_92
    actor_set_pose_114     0x14, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x619
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x183, 0x61A
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x61B
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x184, 0x61C
    textbox_close_92
    actor_set_pose_114     0x14, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x183, 0x61D
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x61E
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x61F
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 1, 5, 0
    actor_set_pose_114     0x14, 1, 5, 0
    actor_set_pose_114     9, 3, 5, 0
    actor_place_77         8, -1, 0x72, 0x1000, 0
    wait_frames_11         0x78
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0x12, 0
    op83                   0x13, 0
    op83                   0x14, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xD, 0, 0
    ret_7
L3288:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x6C, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 9, 0x181, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
    flag_set_45            0x522
    op118                  0x16
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op19                   0, 0
    spawn_slot_22          0, L5624
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         0x1E
    op41                   8
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op19                   0, 1
    wait_frames_11         0x78
    op26                   0
    actor_set_frame_79     8, 0x2F, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xA, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x7C, 0x1000, 0
    actor_place_77         0xA, -1, 0x78, 0x1000, 0
    actor_place_77         0xB, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x183, 0x527
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x528
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x183, 0x529
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x52A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x52B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x183, 0x52C
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x52D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         0xA, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_place_77         0xB, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
    ret_7
L3A60:
    flag_goto_47           L3A9C, 0x44F, 1
    flag_goto_47           L3A9C, 0x4C8, 1
    flag_goto_47           L3A9C, 0x4CA, 0
    set_handler_55         L3AA0
    run_handler_56
L3A9C:
    exit_0
L3AA0:
    flag_set_45            0x4CA
    op58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x7D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_place_77         0x12, -1, 0x83, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D5
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   0x12, 4, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0x1E
    actor_place_77         0x12, -1, 0x83, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D6
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D7
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D8
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA, 0x7D, 0
    ret_7
L3F3C:
    flag_goto_47           L3F78, 0x44F, 1
    flag_goto_47           L3F78, 0x4C8, 1
    flag_goto_47           L3F78, 0x4CA, 0
    set_handler_55         L3F7C
    run_handler_56
L3F78:
    exit_0
L3F7C:
    flag_set_45            0x4CA
    op58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x7E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_place_77         0x12, -1, 0x83, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    camera_look_at_74      0x12, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D5
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   0x12, 4, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0x1E
    actor_place_77         0x12, -1, 0x83, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D6
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D7
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D8
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA, 0x7E, 0
    ret_7
L4418:
    flag_goto_47           L4454, 0x44F, 1
    flag_goto_47           L4454, 0x4C8, 1
    flag_goto_47           L4454, 0x4CA, 0
    set_handler_55         L4458
    run_handler_56
L4454:
    exit_0
L4458:
    flag_set_45            0x4CA
    op58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x84, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op81                   0x12, 4, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_place_77         0x12, -1, 0x86, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 1, 0
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2E0
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA, 0x84, 0
    ret_7
L46F4:
    op88                   3, 0x1F
    op41                   -1
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x1A2, 1, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     9, 0x12, -1, 0
    flag_goto_47           L481C, 0x521, 1
    actor_spawn_53         0x76, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
L481C:
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op19                   0, 0
    spawn_slot_22          0, L5624
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op41                   8
    op19                   0, 1
    wait_frames_11         0x78
    op26                   0
    op138
    textbox_open_90        0, 2, 0
    actor_set_frame_79     9, 2, -1, 0
    say_93                 9, 0x1A2, 0x706
    textbox_close_92
    actor_set_frame_79     9, 0x12, -1, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_frame_79     9, 0x14, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x68
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
    ret_7
L49E8:
    op115                  L4A08, 0, 7, 0
    set_handler_55         L4A0C
    run_handler_56
L4A08:
    exit_0
L4A0C:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    msg_setup_110          1, 1, 1, 0x710, 0x711, 0x710, 0x70F
    if_var_goto_21         L4CCC, 1, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    op132                  0, 0, 0x17B, 4, 0, 7, 2
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x34, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op41                   -1
    op19                   0, 0
    spawn_slot_22          0, L5624
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x5A
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op19                   0, 1
    op41                   8
    wait_frames_11         0x64
    op26                   0
    wait_frames_11         0xF
    textbox_open_90        0, 0xC, 1, 0, 0x12
    op138
    say_93                 0, 0, 0x712
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
L4CCC:
    if_var_goto_21         L4D10, 1, 1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
L4D10:
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L4D3C:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x6C, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 9, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xA, 0x184, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xB, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    flag_set_45            0x526
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op19                   0, 0
    spawn_slot_22          0, L5624
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         0x1E
    op41                   8
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op19                   0, 1
    wait_frames_11         0x78
    op26                   0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2F, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    actor_place_77         9, -1, 0x78, 0x1000, 0
    actor_place_77         0xA, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x183, 0x607
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x184, 0x608
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x183, 0x609
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x184, 0x60A
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x183, 0x60B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_frames_11         0xF0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                9, 0x6E, 0
    ret_7
L5294:
    op88                   3, 0x1F
    actor_spawn_53         0x68, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    flag_goto_47           L5384, 0x521, 1
    actor_spawn_53         0x76, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
L5384:
    op58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x85, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x7D8
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x77
    op83                   8, 0
    op83                   9, 0
    flag_goto_47           L55E8, 0x521, 1
    op83                   0xA, 0
    op83                   0xB, 0
L55E8:
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
    ret_7
L5624:
    draw_68                0, 1, 0x12, 0xF
L5638:
    op29                   0, 0
    if_var_goto_21         L5654, 0, 0
L5654:
    if_var_goto_21         L58E8, 0, 1
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    wait_frames_11         4
    draw_68                0, 1, -1, 0
L58E8:
    wait_frames_11         0
    jump_1                 L5638
L58F8:
    exit_0
L58FC:
    flag_goto_47           L5928, 0x44F, 1
    flag_goto_47           L5928, 0x4C8, 0
    set_handler_55         L5D8C
    run_handler_56
L5928:
    flag_goto_47           L5964, 0x44F, 1
    flag_goto_47           L5964, 0x4C8, 1
    flag_goto_47           L5964, 0xAB9, 0
    set_handler_55         L5DEC
    run_handler_56
L5964:
    flag_goto_47           L59A0, 0x44F, 1
    flag_goto_47           L59A0, 0x4C8, 1
    flag_goto_47           L59A0, 0xAB9, 1
    set_handler_55         L5E54
    run_handler_56
L59A0:
    flag_goto_47           L59CC, 0x450, 1
    flag_goto_47           L59CC, 0x4D6, 0
    set_handler_55         L5EB4
    run_handler_56
L59CC:
    flag_goto_47           L5A08, 0x450, 1
    flag_goto_47           L5A08, 0x4D6, 1
    flag_goto_47           L5A08, 0x4DA, 0
    set_handler_55         L5F14
    run_handler_56
L5A08:
    flag_goto_47           L5A44, 0x450, 1
    flag_goto_47           L5A44, 0x4DA, 1
    flag_goto_47           L5A44, 0x4E9, 0
    set_handler_55         L5F74
    run_handler_56
L5A44:
    flag_goto_47           L5A70, 0x450, 1
    flag_goto_47           L5A70, 0x4E9, 1
    set_handler_55         L5FD4
    run_handler_56
L5A70:
    flag_goto_47           L5A9C, 0x451, 1
    flag_goto_47           L5A9C, 0x4FA, 0
    set_handler_55         L6034
    run_handler_56
L5A9C:
    flag_goto_47           L5AD8, 0x451, 1
    flag_goto_47           L5AD8, 0x4FA, 1
    flag_goto_47           L5AD8, 0x50C, 0
    set_handler_55         L6094
    run_handler_56
L5AD8:
    flag_goto_47           L5B14, 0x451, 1
    flag_goto_47           L5B14, 0x50C, 1
    flag_goto_47           L5B14, 0x517, 0
    set_handler_55         L60F4
    run_handler_56
L5B14:
    flag_goto_47           L5B50, 0x451, 1
    flag_goto_47           L5B50, 0x517, 1
    flag_goto_47           L5B50, 0x522, 0
    set_handler_55         L6154
    run_handler_56
L5B50:
    flag_goto_47           L5B8C, 0x451, 1
    flag_goto_47           L5B8C, 0x522, 1
    flag_goto_47           L5B8C, 0x523, 0
    set_handler_55         L61B4
    run_handler_56
L5B8C:
    flag_goto_47           L5BC8, 0x451, 1
    flag_goto_47           L5BC8, 0x523, 1
    flag_goto_47           L5BC8, 0x461, 0
    set_handler_55         L6214
    run_handler_56
L5BC8:
    flag_goto_47           L5C04, 0x451, 1
    flag_goto_47           L5C04, 0x461, 1
    flag_goto_47           L5C04, 0x462, 0
    set_handler_55         L6274
    run_handler_56
L5C04:
    flag_goto_47           L5C40, 0x451, 1
    flag_goto_47           L5C40, 0x462, 1
    flag_goto_47           L5C40, 0x463, 0
    set_handler_55         L62D4
    run_handler_56
L5C40:
    flag_goto_47           L5C7C, 0x451, 1
    flag_goto_47           L5C7C, 0x463, 1
    flag_goto_47           L5C7C, 0x464, 0
    set_handler_55         L6334
    run_handler_56
L5C7C:
    flag_goto_47           L5CA8, 0x451, 1
    flag_goto_47           L5CA8, 0x464, 1
    set_handler_55         L6394
    run_handler_56
L5CA8:
    flag_goto_47           L5CE4, 0x452, 1
    flag_goto_47           L5CE4, 0x533, 0
    flag_goto_47           L5CE4, 0xB09, 0
    set_handler_55         L63F4
    run_handler_56
L5CE4:
    flag_goto_47           L5D20, 0x452, 1
    flag_goto_47           L5D20, 0x533, 0
    flag_goto_47           L5D20, 0xB09, 1
    set_handler_55         L645C
    run_handler_56
L5D20:
    flag_goto_47           L5D5C, 0x452, 1
    flag_goto_47           L5D5C, 0x533, 1
    flag_goto_47           L5D5C, 0x535, 0
    set_handler_55         L64BC
    run_handler_56
L5D5C:
    flag_goto_47           L5D88, 0x452, 1
    flag_goto_47           L5D88, 0x535, 1
    set_handler_55         L651C
    run_handler_56
L5D88:
    exit_0
L5D8C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBDC
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5DEC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBDD
    textbox_close_92
    flag_set_45            0xAB9
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5E54:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBDE
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5EB4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBFC
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5F14:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBFD
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5F74:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBFE
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5FD4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBFF
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L6034:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC57
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L6094:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC58
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L60F4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC59
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L6154:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L61B4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5B
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L6214:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5C
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L6274:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5D
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L62D4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5E
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L6334:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L6394:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC60
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L63F4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xE69
    textbox_close_92
    flag_set_45            0xB09
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L645C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xE6A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L64BC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xE6B
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L651C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xE6C
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L657C:
    flag_goto_47           L65A8, 0x44F, 1
    flag_goto_47           L65A8, 0xABA, 0
    set_handler_55         L65D8
    run_handler_56
L65A8:
    flag_goto_47           L65D4, 0x44F, 1
    flag_goto_47           L65D4, 0xABA, 1
    set_handler_55         L6640
    run_handler_56
L65D4:
    exit_0
L65D8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1A4, 0xBDF
    textbox_close_92
    flag_set_45            0xABA
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6640:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1A4, 0xBE0
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L66A0:
    flag_goto_47           L66CC, 0x451, 1
    flag_goto_47           L66CC, 0x522, 0
    set_handler_55         L6908
    run_handler_56
L66CC:
    flag_goto_47           L6708, 0x451, 1
    flag_goto_47           L6708, 0x522, 1
    flag_goto_47           L6708, 0x523, 0
    set_handler_55         L6968
    run_handler_56
L6708:
    flag_goto_47           L6744, 0x451, 1
    flag_goto_47           L6744, 0x523, 1
    flag_goto_47           L6744, 0x461, 0
    set_handler_55         L69C8
    run_handler_56
L6744:
    flag_goto_47           L6780, 0x451, 1
    flag_goto_47           L6780, 0x461, 1
    flag_goto_47           L6780, 0x462, 0
    set_handler_55         L6A28
    run_handler_56
L6780:
    flag_goto_47           L67BC, 0x451, 1
    flag_goto_47           L67BC, 0x462, 1
    flag_goto_47           L67BC, 0x463, 0
    set_handler_55         L6A88
    run_handler_56
L67BC:
    flag_goto_47           L67F8, 0x451, 1
    flag_goto_47           L67F8, 0x463, 1
    flag_goto_47           L67F8, 0x464, 0
    set_handler_55         L6AE8
    run_handler_56
L67F8:
    flag_goto_47           L6824, 0x451, 1
    flag_goto_47           L6824, 0x464, 1
    set_handler_55         L6B48
    run_handler_56
L6824:
    flag_goto_47           L6860, 0x452, 1
    flag_goto_47           L6860, 0x533, 0
    flag_goto_47           L6860, 0xB0C, 0
    set_handler_55         L6BA8
    run_handler_56
L6860:
    flag_goto_47           L689C, 0x452, 1
    flag_goto_47           L689C, 0x533, 0
    flag_goto_47           L689C, 0xB0C, 1
    set_handler_55         L6C10
    run_handler_56
L689C:
    flag_goto_47           L68D8, 0x452, 1
    flag_goto_47           L68D8, 0x533, 1
    flag_goto_47           L68D8, 0x535, 0
    set_handler_55         L6C70
    run_handler_56
L68D8:
    flag_goto_47           L6904, 0x452, 1
    flag_goto_47           L6904, 0x535, 1
    set_handler_55         L6CD0
    run_handler_56
L6904:
    exit_0
L6908:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC61
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6968:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC62
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L69C8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC63
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6A28:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC64
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6A88:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC65
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6AE8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC66
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6B48:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC67
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6BA8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xE6D
    textbox_close_92
    flag_set_45            0xB0C
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6C10:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xE6E
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6C70:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xE6F
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6CD0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xE70
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L6D30:
    flag_goto_47           L6D5C, 0x451, 1
    flag_goto_47           L6D5C, 0x522, 0
    set_handler_55         L6F98
    run_handler_56
L6D5C:
    flag_goto_47           L6D98, 0x451, 1
    flag_goto_47           L6D98, 0x522, 1
    flag_goto_47           L6D98, 0x523, 0
    set_handler_55         L6FF8
    run_handler_56
L6D98:
    flag_goto_47           L6DD4, 0x451, 1
    flag_goto_47           L6DD4, 0x523, 1
    flag_goto_47           L6DD4, 0x461, 0
    set_handler_55         L7058
    run_handler_56
L6DD4:
    flag_goto_47           L6E10, 0x451, 1
    flag_goto_47           L6E10, 0x461, 1
    flag_goto_47           L6E10, 0x462, 0
    set_handler_55         L70B8
    run_handler_56
L6E10:
    flag_goto_47           L6E4C, 0x451, 1
    flag_goto_47           L6E4C, 0x462, 1
    flag_goto_47           L6E4C, 0x463, 0
    set_handler_55         L7118
    run_handler_56
L6E4C:
    flag_goto_47           L6E88, 0x451, 1
    flag_goto_47           L6E88, 0x463, 1
    flag_goto_47           L6E88, 0x464, 0
    set_handler_55         L7178
    run_handler_56
L6E88:
    flag_goto_47           L6EB4, 0x451, 1
    flag_goto_47           L6EB4, 0x464, 1
    set_handler_55         L71D8
    run_handler_56
L6EB4:
    flag_goto_47           L6EF0, 0x452, 1
    flag_goto_47           L6EF0, 0x533, 0
    flag_goto_47           L6EF0, 0xB0D, 0
    set_handler_55         L7238
    run_handler_56
L6EF0:
    flag_goto_47           L6F2C, 0x452, 1
    flag_goto_47           L6F2C, 0x533, 0
    flag_goto_47           L6F2C, 0xB0D, 1
    set_handler_55         L72A0
    run_handler_56
L6F2C:
    flag_goto_47           L6F68, 0x452, 1
    flag_goto_47           L6F68, 0x533, 1
    flag_goto_47           L6F68, 0x535, 0
    set_handler_55         L7300
    run_handler_56
L6F68:
    flag_goto_47           L6F94, 0x452, 1
    flag_goto_47           L6F94, 0x535, 1
    set_handler_55         L7360
    run_handler_56
L6F94:
    exit_0
L6F98:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC68
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L6FF8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC69
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L7058:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6A
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L70B8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6B
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L7118:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6C
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L7178:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6D
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L71D8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6E
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L7238:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xE71
    textbox_close_92
    flag_set_45            0xB0D
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L72A0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xE72
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L7300:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xE73
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L7360:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xE74
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L73C0:
    op115                  L740C, 0, 0xC1, 0
    flag_goto_47           L73F0, 0x4C8, 1
    set_handler_55         L7410
    run_handler_56
L73F0:
    flag_goto_47           L740C, 0x4C8, 0
    set_handler_55         L767C
    run_handler_56
L740C:
    exit_0
L7410:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    msg_setup_110          1, 0, 1, 0x790, 0x791, 0x790, 0x78F
    if_var_goto_21         L7590, 0, 0
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x2B, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    op153                  3, 0
    spawn_task_140
    op41                   8
    op153                  0, 0
L7590:
    if_var_goto_21         L75FC, 0, 1
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x39, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
L75FC:
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L767C:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x792
    textbox_close_92
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x39, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L7854:
    set_handler_55         L7860
    exit_0
L7860:
    call_6                 L7AFC
    obj_destroy_51         0
    warp_70                9, 0, 0
L7880:
    set_handler_55         L788C
    exit_0
L788C:
    call_6                 L7AFC
    obj_destroy_51         0
    warp_70                0xD, 0, 0
L78AC:
    op158
    op153                  0, 0
    op176
    op57
L78C4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L7964, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L7944, 0, 0
    op175                  1
    branch5_5              L794C
L7944:
    op175                  0
L794C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L7964:
    wait_frames_11         0
    jump_1                 L78C4
L7974:
    set_handler_55         L7980
    exit_0
L7980:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L79C4, 0x77, 1
    goto_10                L79D4
L79C4:
    op57
    set_handler_55         0
    ret_7
L79D4:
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
    spawn_slot_22          0, LA9C8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L7AFC
    flag_goto_47           L7AD4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L7AD4:
    flag_goto_47           L7AFC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L7AFC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L7B18:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L7B4C:
    set_handler_55         L7B58
    exit_0
L7B58:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L80E8, 0x65, 1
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
    flag_goto_47           L8020, 0x577, 1
    flag_goto_47           L8020, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L8020:
    flag_goto_47           L80C0, 0x453, 0
    flag_goto_47           L8058, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L8058:
    flag_goto_47           L8080, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L8080:
    flag_goto_47           L80A8, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L80A8:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L80C0:
    flag_goto_47           L80E8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L80E8:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L810C:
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
    if_var_goto_21         L81F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L81F8:
    if_var_goto_21         L8234, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L8234:
    if_var_goto_21         L832C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L9350
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L8E58
L832C:
    set_handler_55         0
    ret_7
L8338:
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
    if_var_goto_21         L8424, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L8424:
    if_var_goto_21         L85F4, 0x5000, -1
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
    spawn_slot_22          0, L9390
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L85C4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L859C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L859C:
    flag_goto_47           L85C4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L85C4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L8E58
L85F4:
    set_handler_55         0
    ret_7
L8600:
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
    if_var_goto_21         L86EC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L86EC:
    if_var_goto_21         L88BC, 0x5000, -1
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
    spawn_slot_22          0, L93D0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L888C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L8864, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L8864:
    flag_goto_47           L888C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L888C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L8E58
L88BC:
    set_handler_55         0
    ret_7
L88C8:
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
    if_var_goto_21         L89B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L89B4:
    if_var_goto_21         L8B84, 0x5000, -1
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
    spawn_slot_22          0, L9410
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L8B54, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L8B2C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L8B2C:
    flag_goto_47           L8B54, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L8B54:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L8E58
L8B84:
    set_handler_55         0
    ret_7
L8B90:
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
    if_var_goto_21         L8C7C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L8C7C:
    if_var_goto_21         L8E4C, 0x5000, -1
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
    spawn_slot_22          0, L9410
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L8E1C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L8DF4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L8DF4:
    flag_goto_47           L8E1C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L8E1C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L8E58
L8E4C:
    set_handler_55         0
    ret_7
L8E58:
    op19                   1, 0
    op97
    if_var_goto_21         L8E90, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L8E90:
    if_var_goto_21         L8EB8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L8EB8:
    op153                  0, 0
    if_var_goto_21         L8F04, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L8F04:
    if_var_goto_21         L8F64, 1, 0
    flag_goto_47           L8F3C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L8F3C:
    flag_goto_47           L8F64, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L8F64:
    if_var_goto_21         L8F8C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L8F8C:
    if_var_goto_21         L8FB4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L8FB4:
    if_var_goto_21         L8FDC, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L8FDC:
    if_var_goto_21         L9004, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L9004:
    if_var_goto_21         L902C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L902C:
    if_var_goto_21         L9054, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L9054:
    if_var_goto_21         L907C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L907C:
    if_var_goto_21         L90A4, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L90A4:
    if_var_goto_21         L90CC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L90CC:
    if_var_goto_21         L90F4, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L90F4:
    if_var_goto_21         L911C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L911C:
    if_var_goto_21         L9144, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L9144:
    if_var_goto_21         L916C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L916C:
    if_var_goto_21         L9194, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L9194:
    if_var_goto_21         L91BC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L91BC:
    if_var_goto_21         L91E4, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L91E4:
    if_var_goto_21         L920C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L920C:
    if_var_goto_21         L9234, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L9234:
    if_var_goto_21         L925C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L925C:
    if_var_goto_21         L9284, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L9284:
    if_var_goto_21         L92AC, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L92AC:
    if_var_goto_21         L92D4, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L92D4:
    if_var_goto_21         L92FC, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L92FC:
    if_var_goto_21         L9324, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L9324:
    if_var_goto_21         L934C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L934C:
    ret_7
L9350:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L9390:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L93D0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L9410:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L9450:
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
L9528:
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
L9600:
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
L96D8:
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
L97B0:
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
L9888:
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
L9960:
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
L9A38:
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
L9B10:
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
L9BE8:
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
L9CC0:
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
L9D98:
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
L9E70:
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
LA004:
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
LA198:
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
    spawn_slot_22          0, LA294
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LA294:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LA2D0:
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
    spawn_slot_22          0, LA3CC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LA3CC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LA408:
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
    spawn_slot_22          0, LA670
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LA670:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
LA6AC:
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
    spawn_slot_22          0, LA914
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LA914:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
LA950:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
LA98C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
LA9C8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LAA18:
    exit_0
.data
; data tables
    .word 0x15000C9, 0xC800F8, 0xEC0138, 0x1300086, 0x850108, 0x1080170, 0x1500084, 0x8300F8
    .word 0xF00140, 0x1380082, 0x7E00EC, 0x1300140, 0x200007D, 0x7C0150, 0x1040198, 0x1A0007B
    .word 0x7A00F0, 0xFC0188, 0x1980079, 0x7800EC, 0xF80180, 0x1800077, 0x7600E0, 0xEC0168
    .word 0x1D00075, 0x740138, 0x1100160, 0x1C00073, 0x720130, 0x15800F0, 0x1700071, 0x700128
    .word 0x1180150, 0x170006F, 0x6E0108, 0x1180190, 0x170006D, 0x6C0118, 0xF401B8, 0x110006B
    .word 0x6A0148, 0x1800260, 0x1800068, 0x690110, 0x1080190, 0x1600067, 0x660120, 0x1100140
    .word 0x1200065, 0x640100, 0xFC01A8, 0x1A00000, 0x100F8, 0x1680230, 0x1100002, 0xFFFF0148
    .word 0x1180007, 0x188010C, 0x19800D4, 0x12800DC, 0x60114, 0x1300120, 0x1280130, 0x1380150
    .word 0x1400140, 0x1F00005, 0x2100158, 0x2200148, 0x2000150, 0x40160, 0x12001C0, 0x13001E0
    .word 0x14001C0, 0x13001A0, 0x1A00003, 0x1D000E0, 0x1C000F8, 0x1900100, 0xE8, 0xF00120
    .word 0xE00140, 0xE80150, 0xF80130, 0xE00002, 0x1000150, 0xE10160, 0xC00170, 0x10160
    .word 0x1700260, 0x1800280, 0x1900261, 0x1800240
    .byte 0xFF, 0xFF
