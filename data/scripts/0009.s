; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xF8B8, 0xFA16, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xD, 0, 0
    flags_all_goto_48      L006C, 2, 0x44F, 1, 0x4B7, 0
    op41                   0x2D
    branch5_5              L0074
L006C:
    op41                   8
L0074:
    flag_goto_47           L00AC, 0x44F, 1
    flag_goto_47           L00AC, 0x4B0, 1
    flag_goto_47           L00AC, 0x4B1, 0
    op41                   -1
L00AC:
    op69                   LC810
    flag_goto_47           L0234, 0x44F, 1
    flag_goto_47           L00EC, 0x4B0, 1
    flag_goto_47           L00EC, 0x4B1, 0
    call_6                 L05A8
L00EC:
    flag_goto_47           L0114, 0x4B6, 1
    flag_goto_47           L0114, 0x4B7, 0
    call_6                 L0EF0
L0114:
    flag_goto_47           L013C, 0x4B8, 1
    flag_goto_47           L013C, 0x4B9, 0
    call_6                 L20A0
L013C:
    flag_goto_47           L01E4, 0x4B9, 1
    flag_goto_47           L01E4, 0x4BA, 0
    op133                  6, 0, 0x21E
    op133                  0, 1, 0x21E
    op133                  1, 2, 0x121
    op133                  2, 3, 0x121
    if_var_goto_21         L01E4, 0x5000, 0
    if_var_goto_21         L01E4, 1, 0
    if_var_goto_21         L01E4, 2, 0
    if_var_goto_21         L01E4, 0x5003, 0
    call_6                 L4A84
L01E4:
    flag_goto_47           L020C, 0x4C4, 1
    flag_goto_47           L020C, 0x4C5, 0
    call_6                 L5370
L020C:
    flag_goto_47           L0234, 0x4C7, 1
    flag_goto_47           L0234, 0x4C8, 0
    call_6                 L5A84
L0234:
    flag_goto_47           L026C, 0x450, 1
    flag_goto_47           L026C, 0x4E8, 1
    flag_goto_47           L026C, 0x4E9, 0
    call_6                 L670C
L026C:
    flag_goto_47           L02CC, 0x451, 1
    flag_goto_47           L02A4, 0x520, 1
    flag_goto_47           L02A4, 0x521, 0
    call_6                 L7710
L02A4:
    flag_goto_47           L02CC, 0x526, 1
    flag_goto_47           L02CC, 0x529, 0
    call_6                 L8CEC
L02CC:
    call_6                 L0540
    call_6                 L02FC
    op54                   4, 0, 0
    call_6                 LC9B4
    goto_10                LC748
L02FC:
    flag_goto_47           L033C, 0x4B9, 1
    actor_spawn_53         0x7B, L99E4, 0x12, 0x195, 5, 1, 7, 2, 0, 0, 0
L033C:
    flag_goto_47           L037C, 0x4B9, 1
    actor_spawn_53         0x69, LA7E4, 0x13, 0x1A5, 1, 1, 7, 2, 0, 0, 0
L037C:
    flag_goto_47           L03BC, 0x4B9, 1
    actor_spawn_53         0x74, LAF54, 0x14, 0x1AA, 5, 1, 7, 2, 0, 0, 0
L03BC:
    flag_goto_47           L03FC, 0x4B9, 1
    actor_spawn_53         0x81, LB5F0, 0x16, 0x1A7, 5, 1, 7, 2, 0, 0, 0
L03FC:
    flag_goto_47           L046C, 0x44F, 1
    flag_goto_47           L046C, 0x4B9, 1
    op133                  5, 0, -1
    if_var_goto_21         L046C, 0x3000, 2
    actor_spawn_53         0x89, LB714, 0x15, 0x181, 1, 1, 7, 2, 0, 0, 0
L046C:
    flag_goto_47           L04BC, 0x451, 1
    flag_goto_47           L04BC, 0x4FA, 0
    actor_spawn_53         0x89, LB714, 0x15, 0x181, 1, 1, 7, 2, 0, 0, 0
L04BC:
    flag_goto_47           L04FC, 0x4FA, 1
    actor_spawn_53         0x8E, LB714, 0x17, 0x181, 5, 1, 7, 2, 0, 0, 0
L04FC:
    flag_goto_47           L053C, 0x4FA, 1
    actor_spawn_53         0x89, LBFC8, 0x18, 0x182, 1, 1, 7, 2, 0, 0, 0
L053C:
    ret_7
L0540:
    op52                   0, LC6F0, 1, 0
    op52                   1, L96A4, 1, 0
    op52                   2, L9868, 1, 0
    op52                   3, LC71C, 1, 0
    op52                   4, L4E54, 1, 0
    ret_7
L05A8:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x80, 0, 8, 0x189, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 9, 0x189, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xA, 0x1A5, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_spawn_53         0x75, 0, 0xB, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_spawn_53         0x66, 0, 0xC, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    flag_set_45            0x4B1
    camera_look_at_74      0xB, 0, 0, 0, 0
    wait_camera_73         0
    op71                   0xB, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x16C
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A5, 0x16D
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x16E
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0xF
    op41                   0x33
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x77, 0x2000, 0
    actor_place_77         9, -1, 0x76, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0x3C
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x6C, 0x1000, 0
    actor_place_77         9, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    camera_set_72          0x70, 0xF6, 0x1000, 0
    op81                   0xA, 0, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x16F
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x170
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x189, 0x171
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x172
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    actor_set_frame_79     8, 0x2D, -1, 0
    actor_set_frame_79     9, 0x2D, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2F, -1, 0
    actor_set_frame_79     9, 0x2F, -1, 0
    sound_play_43          0x74
    wait_frames_11         0x3C
    spawn_slot_22          0, L0E48
    spawn_slot_22          1, L0E80
    spawn_slot_22          2, L0EB8
    wait_frames_11         0x14
    actor_set_frame_79     0xA, 0x28, -1, 0
    actor_set_frame_79     0xB, 0x30, -1, 0
    actor_set_frame_79     0xC, 0x28, -1, 0
    op27                   0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, 5, 0
    say_93                 8, 0x189, 0x173
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x174
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x79, 0x1000, 0
    actor_place_77         9, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    op83                   8, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
    ret_7
L0E48:
    obj_create_59          0, 0x9E0, 0, 0xD0, 0x178, 0xF, 0, 0x28, 1, 0
    wait_frames_11         0x46
    exit_0
L0E80:
    obj_create_59          0, 0x9E0, 0, 0xC0, 0x170, 0xF, 0, 0x3C, 1, 0
    wait_frames_11         0x46
    exit_0
L0EB8:
    obj_create_59          0, 0x9E0, 0, 0xE0, 0x180, 0xF, 0, 0x14, 1, 0
    wait_frames_11         0x46
    exit_0
L0EF0:
    op88                   3, 0x1F
    actor_spawn_53         0x6D, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xB, 0x1A6, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_spawn_53         0x65, 0, 0xC, 0x1A5, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 3, 0
    actor_spawn_53         0x75, 0, 0xD, 0x195, 0, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xD, 0x30, -1, 0
    actor_spawn_53         0x66, 0, 0xE, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 7, 0
    flag_set_45            0x4B7
    op58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A6, 0x19C
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_place_77         0xB, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    op75                   0xB, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xB, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_spawn_53         0x73, 0, 9, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x73, 0, 0xA, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x77, 0x1000, 0
    actor_place_77         0xA, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    camera_look_at_74      0xD, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xD, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x19D
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x19E
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x19F
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1A0
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_frame_79     0xD, 0x31, -1, 0
    op80                   0xD, 0
    actor_set_pose_114     0xD, 3, 0, 0
    op95                   0x3C
    wait_frames_11         0xA
    op95                   0x32
    wait_frames_11         0xA
    op95                   0x28
    wait_frames_11         0xA
    op95                   0x1E
    wait_frames_11         0xA
    op95                   0x14
    wait_frames_11         0xA
    op95                   0xA
    wait_frames_11         0xA
    op95                   0
    op41                   -1
    wait_frames_11         0x1E
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0x1E
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1A1
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1A2
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_set_frame_79     0xD, 0x2F, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1A3
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_place_77         0xD, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1A4
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x7C, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1A5
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x7E, 0x1000, 0
    actor_place_77         0xE, -1, 0x7D, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1A6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1A7
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1A8
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1A9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1AA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     0xD, 0x2E, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xD, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1AB
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xC, 3, 3, 0
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1AC
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1AD
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1AE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1AF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L1B70:
    msg_setup_110          1, 0, 1, 0x1B1, 0x1B2, 0x1B1, 0x1B0
    if_var_goto_21         L1BB8, 0, 0
    op95                   -1
    op41                   0x2F
    branch2_2              L1C40
L1BB8:
    if_var_goto_21         L1C38, 0, 1
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1B3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L1C38:
    jump_1                 L1B70
L1C40:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1B4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1B5
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1B6
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1B7
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1B8
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1B9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1BA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1BB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xC, 0x29, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    wait_frames_11         0x3C
    op81                   9, 3, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    draw_68                1, 0, -1, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
    ret_7
L20A0:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 9, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x73, 0, 0xA, 0x181, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 0xB, 0x195, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_spawn_53         0x69, 0, 0xC, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_spawn_53         0x83, 0, 0xD, 0x1AA, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 5, 0
    flag_set_45            0x4B9
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1C0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1C1
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1C2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1C3
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1C4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1C5
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1C6
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1C7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1C8
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1C9
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1CA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1CB
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1CC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xB, 0x33, -1, 0
    actor_set_frame_79     0xD, 0x29, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1CD
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1CE
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xC, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1CF
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_place_77         0xA, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x86, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x87, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x88, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x89, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x7F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1D0
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1D1
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1D2
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1D3
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xC, 3, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1D4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1D5
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1D6
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1D7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1D8
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6D, 0, 0xE, 0x1A7, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 7, 0
    camera_look_at_74      0xE, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A7, 0x1D9
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    actor_place_77         0xE, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A7, 0x1DA
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1DB
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1DC
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1DD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A7, 0x1DE
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    op81                   0xB, 0, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    op82                   0xD, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1DF
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1E0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1E1
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1E2
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1E3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1E4
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1E5
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A7, 0x1E6
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1E7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1E8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xB, 0, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1E9
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 6, 0
    op81                   9, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1EA
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1EB
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1EC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1ED
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x21E, 1
    say_93                 0, 0, 0x1EE
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1EF
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x374, 1
    say_93                 0, 0, 0x1F0
    textbox_close_92
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x377, 1
    say_93                 0, 0, 0x1F1
    textbox_close_92
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x379, 1
    say_93                 0, 0, 0x1F2
    textbox_close_92
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x37A, 1
    say_93                 0, 0, 0x1F3
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1F4
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    actor_place_77         8, -1, 0x8A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         0xB, -1, 0x8B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xB, 3, 1, 0
    camera_set_72          0xB8, 0xAE, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1F5
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         0xD, -1, 0x74, 0x1000, 0
    actor_place_77         0xB, -1, 0x7B, 0x1000, 0
    actor_place_77         0xE, -1, 0x92, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0x81, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 3, 5, 0
    actor_place_77         8, -1, 0x72, 0x1000, 0
    wait_frames_11         0x5A
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 0x72, 0
    ret_7
L3E50:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x16, 3, -1, 0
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
    actor_place_77         0, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0x12, 0
    op81                   0x12, 0, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x1F6
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op132                  0, 0, -1, 7, 0, 7, 2
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 0x64, 0
    ret_7
L4224:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x16, 3, -1, 0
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
    actor_place_77         0, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0x12, 0
    op81                   0x12, 0, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x1F7
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x21E, 1
    say_93                 0, 0, 0x1F8
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op132                  0, 0, -1, 7, 0, 7, 2
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 0x64, 0
    ret_7
L46A4:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x16, 3, -1, 0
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
    actor_place_77         0, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0x12, 0
    op81                   0x12, 0, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x1F9
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op132                  0, 0, -1, 7, 0, 7, 2
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 0x64, 0
    ret_7
L4A84:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x7A, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7F, 0, 9, 0x181, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7B, 0, 0xA, 0x195, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_spawn_53         0x69, 0, 0xB, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_spawn_53         0x74, 0, 0xC, 0x1AA, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 5, 0
    actor_spawn_53         0x81, 0, 0xD, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 5, 0
    flag_set_45            0x4BA
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     8, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x8C, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x1FA
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 1, 0
    ret_7
L4E54:
    flag_goto_47           L4F84, 0x44F, 1
    flag_goto_47           L4F84, 0x4B9, 1
    flag_goto_47           L4F84, 0x4BA, 0
    op133                  6, 0, 0x21E
    op133                  0, 1, 0x21E
    op133                  1, 2, 0x121
    op133                  2, 3, 0x121
    if_var_goto_21         L4F68, 0x5000, 0
    if_var_goto_21         L4EF0, 0x5001, 0
    set_handler_55         L3E50
    run_handler_56
L4EF0:
    if_var_goto_21         L4F2C, 1, 0
    if_var_goto_21         L4F2C, 2, 0
    if_var_goto_21         L4F2C, 3, 0
    set_handler_55         L4224
    run_handler_56
L4F2C:
    if_var_goto_21         L4F68, 1, 0
    if_var_goto_21         L4F68, 0x5002, 0
    if_var_goto_21         L4F68, 3, 0
    set_handler_55         L46A4
    run_handler_56
L4F68:
    if_var_goto_21         L4F84, 0, 0
    set_handler_55         L4F88
    run_handler_56
L4F84:
    exit_0
L4F88:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x16, 3, -1, 0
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
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x2D9
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0x12, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x2DA
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0x12, -1, 0x8C, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    wait_frames_11         0xF
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    actor_set_pose_114     0x12, 1, -1, 0
    actor_set_pose_114     0x13, 1, -1, 0
    actor_set_pose_114     0x14, 1, -1, 0
    actor_set_pose_114     0x16, 1, -1, 0
    ret_7
L5370:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x90, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 0xB, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_spawn_53         0x83, 0, 0xC, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    actor_spawn_53         0x69, 0, 0xD, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_spawn_53         0x81, 0, 0xE, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 5, 0
    flag_set_45            0x4C5
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x73, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_place_77         0xA, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xC, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xA, 0x195, 0x282
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x283
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xA, 0x1AA, 0x284
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x285
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x286
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x287
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 6, 0
    op81                   0xA, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xA, 0x195, 0x288
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x289
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 0x73, 0
    ret_7
L5A84:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x90, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 0xB, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_spawn_53         0x83, 0, 0xC, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    actor_spawn_53         0x69, 0, 0xD, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_spawn_53         0x81, 0, 0xE, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 5, 0
    flag_set_45            0x4C8
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x73, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_place_77         0xA, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xC, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xA, 0x195, 0x2A7
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2A8
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    camera_look_at_74      0xD, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A5, 0x2A9
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2AA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x2AB
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2AC
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x2AD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2AE
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x2AF
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x2B0
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x2B1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2B2
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x2B3
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x2B4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2B5
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x2B6
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x2B7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 1, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2B8
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x2B9
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2BA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2BB
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 0x73, 0
    ret_7
L670C:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x76, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7D, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xA, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_spawn_53         0x74, 0, 0xB, 0x1AA, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_spawn_53         0x81, 0, 0xC, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 5, 0
    flag_set_45            0x4E9
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0x1E
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x3A7
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3A8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x3A9
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3AA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3AB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x3AC
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3AD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x3AE
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_place_77         9, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 0x7D, 0
    ret_7
L6EAC:
    op88                   3, 0x1F
    actor_spawn_53         0x73, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 0xB, 0x195, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_spawn_53         0x83, 0, 0xC, 0x1AA, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 5, 0
    actor_spawn_53         0x81, 0, 0xD, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 5, 0
    flag_set_45            0x4FA
    op58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x3FE
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x3FF
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x400
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x401
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x402
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x403
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x404
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x405
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 2, 0
    op81                   9, 2, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x406
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x407
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x408
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x409
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x40A
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x40B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x40C
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                9, 0x7D, 0
    ret_7
L7710:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x73, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 0xA, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7E, 0, 0xB, 0x184, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xC, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7C, 0, 0xD, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_spawn_53         0x83, 0, 0xE, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_spawn_53         0x81, 0, 0xF, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, 5, 0
    flag_set_45            0x521
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    op124                  4, 0x20000000
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x505
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x506
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x507
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    op81                   9, 2, 0
    op81                   0xB, 2, 0
    op81                   0xC, 2, 0
    op81                   0xD, 2, 0
    op81                   0xE, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xB, 0
    op82                   0xC, 0
    op82                   0xD, 0
    op82                   0xE, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x508
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x183, 0x509
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x50A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x184, 0x50B
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x39, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x50C
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x50D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    op81                   0xB, 2, 0
    op81                   0xC, 2, 0
    op81                   0xD, 2, 0
    op81                   0xE, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xB, 0
    op82                   0xC, 0
    op82                   0xD, 0
    op82                   0xE, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x50E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xE, 3, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x50F
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x510
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x511
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xA, 0x2B, -1, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     8, 1, 4, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xE, 3, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x188, 0x512
    textbox_close_92
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x3A5, 1
    say_93                 0, 0, 0x513
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x514
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x515
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x516
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x517
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x518
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x519
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x51A
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x51B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x183, 0x51C
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x184, 0x51D
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xE, 3, 7, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x51E
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x183, 0x51F
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    op81                   0xB, 6, 0
    op81                   0xC, 6, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    op82                   0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x520
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xB, 2, 0
    op81                   0xC, 2, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    op82                   0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x184, 0x521
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x522
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_place_77         0xA, -1, 0x8F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x87, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_frame_79     0xC, 0x28, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xC, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x183, 0x523
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_place_77         0xC, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x184, 0x524
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         0xB, -1, 0x85, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    op81                   8, 2, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x525
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x526
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    op80                   8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0xF, 0
    draw_68                1, 0, -1, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0xA, 0x6C, 0
    ret_7
L8CEC:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x89, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 0xB, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_spawn_53         0x69, 0, 0xC, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_spawn_53         0x83, 0, 0xD, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_spawn_53         0x81, 0, 0xE, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 5, 0
    flag_set_45            0x529
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 3, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x60C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x60D
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xC, 1, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x60E
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xC, 1, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    op124                  4, 0x20000000
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x60F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xC, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    op124                  4, 0x20000000
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x610
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    op124                  4, 0x20000000
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x611
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    op81                   0xC, 3, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x612
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 2, 0
    op81                   9, 2, 0
    op81                   0xB, 2, 0
    op81                   0xD, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xB, 0
    op82                   0xD, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x613
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x614
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x615
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6E, 0x1000, 0
    wait_frames_11         0x1E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA, 1, 0
    ret_7
L96A4:
    flag_goto_47           L96C0, 0x44E, 0
    set_handler_55         L96C4
    run_handler_56
L96C0:
    exit_0
L96C4:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0xA6, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    op153                  3, 0
    op151                  0
    flag_goto_47           L97D0, 0x4B9, 1
    flag_goto_47           L97D0, 0x4BA, 0
    obj_destroy_51         0
    warp_70                9, 0x71, 0
L97D0:
    op41                   8
    screen_fade_86         0, 0, 0x1E
    wait_fade_87           0
    op153                  0, 0
    actor_place_77         0, -1, 0xA7, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L9868:
    set_handler_55         L9878
    run_handler_56
    exit_0
L9878:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0xAB, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    op153                  3, 0
    op152                  0
    op41                   8
    screen_fade_86         0, 0, 0x1E
    wait_fade_87           0
    op153                  0, 0
    actor_place_77         0, -1, 0xAC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L99E4:
    flag_goto_47           L9B78, 0x44F, 1
    flag_goto_47           L9A10, 0x4BA, 0
    set_handler_55         L9E74
    run_handler_56
L9A10:
    flag_goto_47           L9A4C, 0x4BA, 1
    flag_goto_47           L9A4C, 0x4C0, 0
    flag_goto_47           L9A4C, 0xAB5, 0
    set_handler_55         L9ED4
    run_handler_56
L9A4C:
    flag_goto_47           L9A88, 0x4BA, 1
    flag_goto_47           L9A88, 0x4C0, 0
    flag_goto_47           L9A88, 0xAB5, 1
    set_handler_55         L9F3C
    run_handler_56
L9A88:
    op133                  2, 6, 0x122
    flag_goto_47           L9AC4, 0x4C0, 1
    if_var_goto_21         L9AC4, 6, 0
    set_handler_55         L9F9C
    run_handler_56
L9AC4:
    flag_goto_47           L9B00, 0x4C0, 1
    flag_goto_47           L9B00, 0x4C4, 0
    if_var_goto_21         L9B00, 0x5006, 0
    set_handler_55         L9FFC
    run_handler_56
L9B00:
    flag_goto_47           L9B3C, 0x4C0, 1
    flag_goto_47           L9B3C, 0x4C4, 1
    flag_goto_47           L9B3C, 0x4C8, 0
    set_handler_55         LA05C
    run_handler_56
L9B3C:
    flag_goto_47           L9B78, 0x4C0, 1
    flag_goto_47           L9B78, 0x4C4, 1
    flag_goto_47           L9B78, 0x4C8, 1
    set_handler_55         LA0BC
    run_handler_56
L9B78:
    flag_goto_47           L9C18, 0x450, 1
    flag_goto_47           L9BA4, 0x4D6, 0
    set_handler_55         LA11C
    run_handler_56
L9BA4:
    flag_goto_47           L9BD0, 0x4D6, 1
    flag_goto_47           L9BD0, 0x4DA, 0
    set_handler_55         LA17C
    run_handler_56
L9BD0:
    flag_goto_47           L9BFC, 0x4DA, 1
    flag_goto_47           L9BFC, 0x4E9, 0
    set_handler_55         LA1DC
    run_handler_56
L9BFC:
    flag_goto_47           L9C18, 0x4E9, 1
    set_handler_55         LA23C
    run_handler_56
L9C18:
    flag_goto_47           L9DC0, 0x451, 1
    flag_goto_47           L9C44, 0x4FA, 0
    set_handler_55         LA29C
    run_handler_56
L9C44:
    flag_goto_47           L9C70, 0x4FA, 1
    flag_goto_47           L9C70, 0x50C, 0
    set_handler_55         LA2FC
    run_handler_56
L9C70:
    flag_goto_47           L9C9C, 0x50C, 1
    flag_goto_47           L9C9C, 0x517, 0
    set_handler_55         LA35C
    run_handler_56
L9C9C:
    flag_goto_47           L9CC8, 0x517, 1
    flag_goto_47           L9CC8, 0x522, 0
    set_handler_55         LA3BC
    run_handler_56
L9CC8:
    flag_goto_47           L9CF4, 0x522, 1
    flag_goto_47           L9CF4, 0x523, 0
    set_handler_55         LA41C
    run_handler_56
L9CF4:
    flag_goto_47           L9D20, 0x523, 1
    flag_goto_47           L9D20, 0x461, 0
    set_handler_55         LA47C
    run_handler_56
L9D20:
    flag_goto_47           L9D4C, 0x461, 1
    flag_goto_47           L9D4C, 0x462, 0
    set_handler_55         LA4DC
    run_handler_56
L9D4C:
    flag_goto_47           L9D78, 0x462, 1
    flag_goto_47           L9D78, 0x463, 0
    set_handler_55         LA53C
    run_handler_56
L9D78:
    flag_goto_47           L9DA4, 0x463, 1
    flag_goto_47           L9DA4, 0x464, 0
    set_handler_55         LA59C
    run_handler_56
L9DA4:
    flag_goto_47           L9DC0, 0x464, 1
    set_handler_55         LA5FC
    run_handler_56
L9DC0:
    flag_goto_47           L9E70, 0x452, 1
    flag_goto_47           L9DFC, 0x533, 0
    flag_goto_47           L9DFC, 0xB04, 0
    set_handler_55         LA65C
    run_handler_56
L9DFC:
    flag_goto_47           L9E28, 0x533, 0
    flag_goto_47           L9E28, 0xB04, 1
    set_handler_55         LA6C4
    run_handler_56
L9E28:
    flag_goto_47           L9E54, 0x533, 1
    flag_goto_47           L9E54, 0x535, 0
    set_handler_55         LA724
    run_handler_56
L9E54:
    flag_goto_47           L9E70, 0x535, 1
    set_handler_55         LA784
    run_handler_56
L9E70:
    exit_0
L9E74:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBCF
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L9ED4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD0
    textbox_close_92
    flag_set_45            0xAB5
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L9F3C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD1
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L9F9C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD2
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L9FFC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD3
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA05C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD4
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA0BC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD5
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA11C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBF4
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA17C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBF5
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA1DC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBF6
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA23C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBF7
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA29C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC30
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA2FC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC31
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA35C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC32
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA3BC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC33
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA41C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC34
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA47C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC35
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA4DC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC36
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA53C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC37
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA59C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC38
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA5FC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC39
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA65C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xE59
    textbox_close_92
    flag_set_45            0xB04
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA6C4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xE5A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA724:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xE5B
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA784:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xE5C
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LA7E4:
    set_handler_55         LA7F4
    run_handler_56
    exit_0
LA7F4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x7F4
    textbox_close_92
    op19                   0, 3
    op19                   1, 2
    op19                   2, 3
    op19                   3, 3
    op19                   4, 2
    op19                   5, 3
LA878:
    msg_setup_110          v0, 0, 8, 0x7F5, 0x7F6, 0x7F7, 0x7F8
    if_var_goto_21         LAAC0, 0, 0
LA8A8:
    msg_setup_110          v1, 1, 4, 0x7F9, 0x7FA, 0x7FB, 0x7F9
    if_var_goto_21         LA9B4, 1, 0
LA8D8:
    msg_setup_110          v2, 2, 8, 0x7FC, 0x7FD, 0x7FE, 0x7FF
    if_var_goto_21         LA92C, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x804
    textbox_close_92
LA92C:
    if_var_goto_21         LA960, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x805
    textbox_close_92
LA960:
    if_var_goto_21         LA994, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x806
    textbox_close_92
LA994:
    if_var_goto_21         LA9AC, 2, 3
    branch2_2              LA9B4
LA9AC:
    jump_1                 LA8D8
LA9B4:
    if_var_goto_21         LAAA0, 1, 1
LA9C4:
    msg_setup_110          v2, 2, 8, 0x800, 0x801, 0x802, 0x803
    if_var_goto_21         LAA18, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x807
    textbox_close_92
LAA18:
    if_var_goto_21         LAA4C, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x808
    textbox_close_92
LAA4C:
    if_var_goto_21         LAA80, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x809
    textbox_close_92
LAA80:
    if_var_goto_21         LAA98, 2, 3
    branch2_2              LAAA0
LAA98:
    jump_1                 LA9C4
LAAA0:
    if_var_goto_21         LAAB8, 1, 2
    branch2_2              LAAC0
LAAB8:
    jump_1                 LA8A8
LAAC0:
    if_var_goto_21         LAE24, 0, 1
LAAD0:
    msg_setup_110          v1, 1, 4, 0x80A, 0x80B, 0x80C, 0x80A
    if_var_goto_21         LAD18, 1, 0
LAB00:
    msg_setup_110          v4, 4, 4, 0x80D, 0x80E, 0x80F, 0x80D
    if_var_goto_21         LAC0C, 4, 0
LAB30:
    msg_setup_110          v3, 3, 8, 0x814, 0x815, 0x816, 0x817
    if_var_goto_21         LAB84, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81F
    textbox_close_92
LAB84:
    if_var_goto_21         LABB8, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x820
    textbox_close_92
LABB8:
    if_var_goto_21         LABEC, 3, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x821
    textbox_close_92
LABEC:
    if_var_goto_21         LAC04, 3, 3
    branch2_2              LAC0C
LAC04:
    jump_1                 LAB30
LAC0C:
    if_var_goto_21         LACF8, 4, 1
LAC1C:
    msg_setup_110          v3, 3, 8, 0x818, 0x819, 0x81A, 0x81B
    if_var_goto_21         LAC70, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x822
    textbox_close_92
LAC70:
    if_var_goto_21         LACA4, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x823
    textbox_close_92
LACA4:
    if_var_goto_21         LACD8, 3, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x824
    textbox_close_92
LACD8:
    if_var_goto_21         LACF0, 3, 3
    branch2_2              LACF8
LACF0:
    jump_1                 LAC1C
LACF8:
    if_var_goto_21         LAD10, 4, 2
    branch2_2              LAD18
LAD10:
    jump_1                 LAB00
LAD18:
    if_var_goto_21         LAE04, 1, 1
LAD28:
    msg_setup_110          v2, 2, 8, 0x810, 0x811, 0x812, 0x813
    if_var_goto_21         LAD7C, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81C
    textbox_close_92
LAD7C:
    if_var_goto_21         LADB0, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81D
    textbox_close_92
LADB0:
    if_var_goto_21         LADE4, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81E
    textbox_close_92
LADE4:
    if_var_goto_21         LADFC, 2, 3
    branch2_2              LAE04
LADFC:
    jump_1                 LAD28
LAE04:
    if_var_goto_21         LAE1C, 1, 2
    branch2_2              LAE24
LAE1C:
    jump_1                 LAAD0
LAE24:
    if_var_goto_21         LAF10, 0, 2
LAE34:
    msg_setup_110          v5, 5, 8, 0x825, 0x826, 0x827, 0x828
    if_var_goto_21         LAE88, 5, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x829
    textbox_close_92
LAE88:
    if_var_goto_21         LAEBC, 5, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x82A
    textbox_close_92
LAEBC:
    if_var_goto_21         LAEF0, 5, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x82B
    textbox_close_92
LAEF0:
    if_var_goto_21         LAF08, 5, 3
    branch2_2              LAF10
LAF08:
    jump_1                 LAE34
LAF10:
    if_var_goto_21         LAF28, 0, 3
    branch2_2              LAF30
LAF28:
    jump_1                 LA878
LAF30:
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LAF54:
    set_handler_55         LAF64
    run_handler_56
    exit_0
LAF64:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 3, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x862
    textbox_close_92
    op19                   0, 3
    op19                   1, 2
    op19                   2, 3
    flag_goto_47           LB02C, 0x49D, 0
    op19                   3, 2
LB02C:
    flag_goto_47           LB048, 0x49D, 1
    op19                   3, 3
LB048:
    msg_setup_110          v0, 0, 8, 0x863, 0x869, 0x87C, 0x87B
    if_var_goto_21         LB170, 0, 0
LB078:
    msg_setup_110          v1, 1, 4, 0x864, 0x865, 0x866, 0x864
    if_var_goto_21         LB0F4, 1, 0
    draw_68                1, 0, 0x7C, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x867
    textbox_close_92
    draw_68                1, 0, -1, 0
LB0F4:
    if_var_goto_21         LB150, 1, 1
    draw_68                1, 0, 0x7B, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x868
    textbox_close_92
    draw_68                1, 0, -1, 0
LB150:
    if_var_goto_21         LB168, 1, 2
    branch2_2              LB170
LB168:
    jump_1                 LB078
LB170:
    if_var_goto_21         LB4F0, 0, 1
LB180:
    msg_setup_110          v1, 1, 4, 0x86A, 0x86B, 0x86C, 0x86A
    if_var_goto_21         LB36C, 1, 0
LB1B0:
    flag_goto_47           LB1E0, 0x49D, 0
    msg_setup_110          v3, 3, 4, 0x86D, 0x86E, 0x870, 0x86D
LB1E0:
    flag_goto_47           LB210, 0x49D, 1
    msg_setup_110          v3, 3, 8, 0x86D, 0x86E, 0x86F, 0x870
LB210:
    if_var_goto_21         LB26C, 3, 0
    draw_68                1, 0, 0x7A, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x875
    textbox_close_92
    draw_68                1, 0, -1, 0
LB26C:
    if_var_goto_21         LB2C8, 3, 1
    draw_68                1, 0, 0x80, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x876
    textbox_close_92
    draw_68                1, 0, -1, 0
LB2C8:
    if_var_goto_21         LB34C, 3, 2
    flag_goto_47           LB2F0, 0x49D, 0
    branch2_2              LB36C
LB2F0:
    flag_goto_47           LB34C, 0x49D, 1
    draw_68                1, 0, 0x79, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x877
    textbox_close_92
    draw_68                1, 0, -1, 0
LB34C:
    if_var_goto_21         LB364, 3, 3
    branch2_2              LB36C
LB364:
    jump_1                 LB1B0
LB36C:
    if_var_goto_21         LB4D0, 1, 1
LB37C:
    msg_setup_110          v2, 2, 8, 0x871, 0x872, 0x873, 0x874
    if_var_goto_21         LB3F8, 2, 0
    draw_68                1, 0, 0x7E, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x878
    textbox_close_92
    draw_68                1, 0, -1, 0
LB3F8:
    if_var_goto_21         LB454, 2, 1
    draw_68                1, 0, 0x7F, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x879
    textbox_close_92
    draw_68                1, 0, -1, 0
LB454:
    if_var_goto_21         LB4B0, 2, 2
    draw_68                1, 0, 0x7D, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x87A
    textbox_close_92
    draw_68                1, 0, -1, 0
LB4B0:
    if_var_goto_21         LB4C8, 2, 3
    branch2_2              LB4D0
LB4C8:
    jump_1                 LB37C
LB4D0:
    if_var_goto_21         LB4E8, 1, 2
    branch2_2              LB4F0
LB4E8:
    jump_1                 LB180
LB4F0:
    if_var_goto_21         LB574, 0, 2
    draw_68                1, 1, 0x83, 8
    draw_68                1, 0, 0x84, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x87D
    textbox_close_92
    draw_68                1, 0, -1, 0
    draw_68                1, 1, -1, 0
LB574:
    if_var_goto_21         LB58C, 0, 3
    branch2_2              LB594
LB58C:
    jump_1                 LB048
LB594:
    actor_set_pose_114     0x14, 1, 5, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 3, -1, 0
    op153                  0, 0
    op57
    set_handler_55         0
    ret_7
LB5F0:
    flag_goto_47           LB60C, 0x4BA, 0
    set_handler_55         LB62C
    run_handler_56
LB60C:
    flag_goto_47           LB628, 0x4BA, 1
    set_handler_55         LB68C
    run_handler_56
LB628:
    exit_0
LB62C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1A7, 0xBDA
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LB68C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1A7, 0xBDB
    textbox_close_92
    op153                  3, 0
    spawn_task_120         0
    op41                   8
    op153                  0, 0
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LB714:
    flag_goto_47           LB75C, 0x44F, 1
    flag_goto_47           LB740, 0xABE, 0
    set_handler_55         LB9B8
    run_handler_56
LB740:
    flag_goto_47           LB75C, 0xABE, 1
    set_handler_55         LBA20
    run_handler_56
LB75C:
    flag_goto_47           LB904, 0x451, 1
    flag_goto_47           LB788, 0x4FA, 0
    set_handler_55         LBA80
    run_handler_56
LB788:
    flag_goto_47           LB7B4, 0x4FA, 1
    flag_goto_47           LB7B4, 0x50C, 0
    set_handler_55         LBAE0
    run_handler_56
LB7B4:
    flag_goto_47           LB7E0, 0x50C, 1
    flag_goto_47           LB7E0, 0x517, 0
    set_handler_55         LBB40
    run_handler_56
LB7E0:
    flag_goto_47           LB80C, 0x517, 1
    flag_goto_47           LB80C, 0x522, 0
    set_handler_55         LBBA0
    run_handler_56
LB80C:
    flag_goto_47           LB838, 0x522, 1
    flag_goto_47           LB838, 0x523, 0
    set_handler_55         LBC00
    run_handler_56
LB838:
    flag_goto_47           LB864, 0x523, 1
    flag_goto_47           LB864, 0x461, 0
    set_handler_55         LBC60
    run_handler_56
LB864:
    flag_goto_47           LB890, 0x461, 1
    flag_goto_47           LB890, 0x462, 0
    set_handler_55         LBCC0
    run_handler_56
LB890:
    flag_goto_47           LB8BC, 0x462, 1
    flag_goto_47           LB8BC, 0x463, 0
    set_handler_55         LBD20
    run_handler_56
LB8BC:
    flag_goto_47           LB8E8, 0x463, 1
    flag_goto_47           LB8E8, 0x464, 0
    set_handler_55         LBD80
    run_handler_56
LB8E8:
    flag_goto_47           LB904, 0x464, 1
    set_handler_55         LBDE0
    run_handler_56
LB904:
    flag_goto_47           LB9B4, 0x452, 1
    flag_goto_47           LB940, 0x533, 0
    flag_goto_47           LB940, 0xB07, 0
    set_handler_55         LBE40
    run_handler_56
LB940:
    flag_goto_47           LB96C, 0x533, 0
    flag_goto_47           LB96C, 0xB07, 1
    set_handler_55         LBEA8
    run_handler_56
LB96C:
    flag_goto_47           LB998, 0x533, 1
    flag_goto_47           LB998, 0x535, 0
    set_handler_55         LBF08
    run_handler_56
LB998:
    flag_goto_47           LB9B4, 0x535, 1
    set_handler_55         LBF68
    run_handler_56
LB9B4:
    exit_0
LB9B8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x181, 0xBD8
    textbox_close_92
    flag_set_45            0xABE
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LBA20:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x181, 0xBD9
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LBA80:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x181, 0xC44
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LBAE0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC45
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBB40:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC46
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBBA0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC47
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBC00:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC48
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBC60:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC49
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBCC0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC4A
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBD20:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC4B
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBD80:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC4C
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBDE0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC4D
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBE40:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xE61
    textbox_close_92
    flag_set_45            0xB07
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBEA8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xE62
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBF08:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xE63
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBF68:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xE64
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
LBFC8:
    flag_goto_47           LC154, 0x451, 1
    flag_goto_47           LC004, 0x4FA, 1
    flag_goto_47           LC004, 0x50C, 0
    set_handler_55         LC208
    run_handler_56
LC004:
    flag_goto_47           LC030, 0x50C, 1
    flag_goto_47           LC030, 0x517, 0
    set_handler_55         LC268
    run_handler_56
LC030:
    flag_goto_47           LC05C, 0x517, 1
    flag_goto_47           LC05C, 0x522, 0
    set_handler_55         LC2C8
    run_handler_56
LC05C:
    flag_goto_47           LC088, 0x522, 1
    flag_goto_47           LC088, 0x523, 0
    set_handler_55         LC328
    run_handler_56
LC088:
    flag_goto_47           LC0B4, 0x523, 1
    flag_goto_47           LC0B4, 0x461, 0
    set_handler_55         LC388
    run_handler_56
LC0B4:
    flag_goto_47           LC0E0, 0x461, 1
    flag_goto_47           LC0E0, 0x462, 0
    set_handler_55         LC3E8
    run_handler_56
LC0E0:
    flag_goto_47           LC10C, 0x462, 1
    flag_goto_47           LC10C, 0x463, 0
    set_handler_55         LC448
    run_handler_56
LC10C:
    flag_goto_47           LC138, 0x463, 1
    flag_goto_47           LC138, 0x464, 0
    set_handler_55         LC4A8
    run_handler_56
LC138:
    flag_goto_47           LC154, 0x464, 1
    set_handler_55         LC508
    run_handler_56
LC154:
    flag_goto_47           LC204, 0x452, 1
    flag_goto_47           LC190, 0x533, 0
    flag_goto_47           LC190, 0xB08, 0
    set_handler_55         LC568
    run_handler_56
LC190:
    flag_goto_47           LC1BC, 0x533, 0
    flag_goto_47           LC1BC, 0xB08, 1
    set_handler_55         LC5D0
    run_handler_56
LC1BC:
    flag_goto_47           LC1E8, 0x533, 1
    flag_goto_47           LC1E8, 0x535, 0
    set_handler_55         LC630
    run_handler_56
LC1E8:
    flag_goto_47           LC204, 0x535, 1
    set_handler_55         LC690
    run_handler_56
LC204:
    exit_0
LC208:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC4E
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC268:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC4F
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC2C8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC50
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC328:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC51
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC388:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC52
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC3E8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC53
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC448:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC54
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC4A8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC55
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC508:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC56
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC568:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xE65
    textbox_close_92
    flag_set_45            0xB08
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC5D0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xE66
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC630:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xE67
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC690:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xE68
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
LC6F0:
    set_handler_55         LC6FC
    exit_0
LC6FC:
    call_6                 LC998
    obj_destroy_51         0
    warp_70                0xA, 1, 0
LC71C:
    set_handler_55         LC728
    exit_0
LC728:
    call_6                 LC998
    obj_destroy_51         0
    warp_70                0xB, 1, 0
LC748:
    op158
    op153                  0, 0
    op176
    op57
LC760:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           LC800, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         LC7E0, 0, 0
    op175                  1
    branch5_5              LC7E8
LC7E0:
    op175                  0
LC7E8:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
LC800:
    wait_frames_11         0
    jump_1                 LC760
LC810:
    set_handler_55         LC81C
    exit_0
LC81C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           LC860, 0x77, 1
    goto_10                LC870
LC860:
    op57
    set_handler_55         0
    ret_7
LC870:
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
    spawn_slot_22          0, LF864
    wait_frames_11         0x5A
    op26                   0
    call_6                 LC998
    flag_goto_47           LC970, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
LC970:
    flag_goto_47           LC998, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
LC998:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
LC9B4:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
LC9E8:
    set_handler_55         LC9F4
    exit_0
LC9F4:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           LCF84, 0x65, 1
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
    flag_goto_47           LCEBC, 0x577, 1
    flag_goto_47           LCEBC, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
LCEBC:
    flag_goto_47           LCF5C, 0x453, 0
    flag_goto_47           LCEF4, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
LCEF4:
    flag_goto_47           LCF1C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
LCF1C:
    flag_goto_47           LCF44, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
LCF44:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
LCF5C:
    flag_goto_47           LCF84, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
LCF84:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
LCFA8:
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
    if_var_goto_21         LD094, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LD094:
    if_var_goto_21         LD0D0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LD0D0:
    if_var_goto_21         LD1C8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, LE1EC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 LDCF4
LD1C8:
    set_handler_55         0
    ret_7
LD1D4:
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
    if_var_goto_21         LD2C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LD2C0:
    if_var_goto_21         LD490, 0x5000, -1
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
    spawn_slot_22          0, LE22C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LD460, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LD438, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LD438:
    flag_goto_47           LD460, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LD460:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LDCF4
LD490:
    set_handler_55         0
    ret_7
LD49C:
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
    if_var_goto_21         LD588, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LD588:
    if_var_goto_21         LD758, 0x5000, -1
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
    spawn_slot_22          0, LE26C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LD728, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LD700, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LD700:
    flag_goto_47           LD728, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LD728:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LDCF4
LD758:
    set_handler_55         0
    ret_7
LD764:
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
    if_var_goto_21         LD850, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LD850:
    if_var_goto_21         LDA20, 0x5000, -1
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
    spawn_slot_22          0, LE2AC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LD9F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LD9C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LD9C8:
    flag_goto_47           LD9F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LD9F0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LDCF4
LDA20:
    set_handler_55         0
    ret_7
LDA2C:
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
    if_var_goto_21         LDB18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LDB18:
    if_var_goto_21         LDCE8, 0x5000, -1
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
    spawn_slot_22          0, LE2AC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LDCB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LDC90, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LDC90:
    flag_goto_47           LDCB8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LDCB8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LDCF4
LDCE8:
    set_handler_55         0
    ret_7
LDCF4:
    op19                   1, 0
    op97
    if_var_goto_21         LDD2C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
LDD2C:
    if_var_goto_21         LDD54, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
LDD54:
    op153                  0, 0
    if_var_goto_21         LDDA0, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
LDDA0:
    if_var_goto_21         LDE00, 1, 0
    flag_goto_47           LDDD8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LDDD8:
    flag_goto_47           LDE00, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LDE00:
    if_var_goto_21         LDE28, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
LDE28:
    if_var_goto_21         LDE50, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
LDE50:
    if_var_goto_21         LDE78, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
LDE78:
    if_var_goto_21         LDEA0, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
LDEA0:
    if_var_goto_21         LDEC8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
LDEC8:
    if_var_goto_21         LDEF0, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
LDEF0:
    if_var_goto_21         LDF18, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
LDF18:
    if_var_goto_21         LDF40, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
LDF40:
    if_var_goto_21         LDF68, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
LDF68:
    if_var_goto_21         LDF90, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
LDF90:
    if_var_goto_21         LDFB8, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
LDFB8:
    if_var_goto_21         LDFE0, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
LDFE0:
    if_var_goto_21         LE008, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
LE008:
    if_var_goto_21         LE030, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
LE030:
    if_var_goto_21         LE058, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
LE058:
    if_var_goto_21         LE080, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
LE080:
    if_var_goto_21         LE0A8, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
LE0A8:
    if_var_goto_21         LE0D0, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
LE0D0:
    if_var_goto_21         LE0F8, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
LE0F8:
    if_var_goto_21         LE120, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
LE120:
    if_var_goto_21         LE148, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
LE148:
    if_var_goto_21         LE170, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
LE170:
    if_var_goto_21         LE198, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
LE198:
    if_var_goto_21         LE1C0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
LE1C0:
    if_var_goto_21         LE1E8, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
LE1E8:
    ret_7
LE1EC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LE22C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LE26C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LE2AC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LE2EC:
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
LE3C4:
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
LE49C:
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
LE574:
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
LE64C:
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
LE724:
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
LE7FC:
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
LE8D4:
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
LE9AC:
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
LEA84:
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
LEB5C:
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
LEC34:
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
LED0C:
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
LEEA0:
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
LF034:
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
    spawn_slot_22          0, LF130
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LF130:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LF16C:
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
    spawn_slot_22          0, LF268
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LF268:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LF2A4:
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
    spawn_slot_22          0, LF50C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LF50C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
LF548:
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
    spawn_slot_22          0, LF7B0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LF7B0:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
LF7EC:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
LF828:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
LF864:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LF8B4:
    exit_0
.data
; data tables
    .word 0xB00190, 0xAC0168, 0x13801B0, 0x1D000AB, 0xAA0128, 0x13001C0, 0x15000A7, 0xA60108
    .word 0xF80170, 0x16000A5, 0x920100, 0x11800B0, 0x1800091, 0x900180, 0xD00040, 0xA0008F
    .word 0x8E0100, 0x1300140, 0x120008D, 0x8C0140, 0x1200120, 0x100008B, 0x8A0130, 0x13800F0
    .word 0xC00089, 0x8800A0, 0xB000A0, 0x800087, 0x8600D0, 0xE00060, 0x800085, 0x840110
    .word 0x1480130, 0x1400083, 0x820150, 0x1580150, 0xE00081, 0x800100, 0x1880190, 0xD0007F
    .word 0x7D00A8, 0x1600120, 0x110007C, 0x7E0158, 0x1500100, 0x100007B, 0x7A0110, 0xF80170
    .word 0xD00079, 0x780148, 0x16800F0, 0x1100077, 0x760148, 0x1580130, 0xD00075, 0x740178
    .word 0x1400160, 0x1200073, 0x720150, 0x1280110, 0x1500071, 0x700108, 0x1080090, 0x70006F
    .word 0x6E00E8, 0xD80050, 0x1A0006D, 0x6C0190, 0x15800F0, 0x110006B, 0x6A0168, 0x1600140
    .word 0xE00069, 0x6800B0, 0x1380130, 0x1500067, 0x660148, 0x18000E0, 0xC00065, 0x640170
    .word 0x1400100, 0x500000, 0x100D8, 0x1080150, 0x1B00002, 0x30138, 0x19001A0, 0x4FFFF
    .word 0x1980170, 0x17801B0, 0x18001C0, 0x1A00180, 0x1900003, 0x1CF01A8, 0x1F00188, 0x1B00198
    .word 0x201B8, 0x12801F0, 0x13801D1, 0x12801B0, 0x11801D0, 0x1900001, 0x17100F8, 0x1500108
    .word 0x17000F8, 0xE8, 0xCC0018, 0xBC0038, 0xC80050, 0xD80030
    .byte 0xFF, 0xFF
