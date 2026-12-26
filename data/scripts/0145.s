; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4A38, 0x4AEE, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x95, 0, 0
    op41                   0x1F
    op69                   L1990
    stage_trigger_99       -1, L1B68
    call_6                 L0230
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L1B34
    goto_10                L18C8
L008C:
    flag_goto_47           L00CC, 0x506, 1
    actor_spawn_53         0x191, L08A0, 0x16, 0x24F, 3, 1, 7, 2, 0, 0, 0
L00CC:
    flag_goto_47           L010C, 0x506, 0
    actor_spawn_53         0x190, L4A34, 0x15, 0x24F, 5, 1, 7, 2, 0, 0, 0
L010C:
    flag_goto_47           L017C, 0x9C9, 0
    actor_spawn_53         0x1F5, L4A34, 0x12, 0x26E, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4A34, 0x13, 0x271, 4, 3, 7, 2, 0, 0, 0
L017C:
    flag_goto_47           L01EC, 0x9C9, 1
    actor_spawn_53         0x1F5, L4A34, 0x12, 0x26E, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4A34, 0x13, 0x271, 5, 3, 7, 2, 0, 0, 0
L01EC:
    flag_goto_47           L022C, 0x811, 0
    actor_spawn_53         0x258, L0D24, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L022C:
    ret_7
L0230:
    op52                   0, L15B4, 1, 0
    op52                   1, L15E0, 1, 0
    op52                   2, L160C, 1, 0
    op52                   3, L0DFC, 3, 0
    op52                   4, L0E64, 3, 0
    op52                   5, L0ECC, 3, 0
    op52                   6, L0F34, 3, 0
    op52                   7, L0F9C, 3, 0
    op52                   8, L1004, 3, 0
    op52                   9, L106C, 3, 0
    op52                   0xA, L10D4, 3, 0
    op52                   0xB, L113C, 3, 0
    op52                   0xC, L11A4, 3, 0
    op52                   0xD, L120C, 3, 0
    op52                   0xF, L0388, 1, 0
    op52                   0x10, L0614, 1, 0
    op52                   0x320, L1638, 1, 0
    ret_7
L0388:
    flag_goto_47           L03A4, 0x506, 0
    set_handler_55         L03A8
    run_handler_56
L03A4:
    exit_0
L03A8:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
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
    actor_place_77         0, -1, 0x192, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op81                   0x15, 4, 0
    sound_play_43          0x6A
    op82                   0x15, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x15, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x24F, 0x7DC
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    op81                   0, 2, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x193, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_set_pose_114     0x15, 1, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L0614:
    flag_goto_47           L0630, 0x506, 0
    set_handler_55         L0634
    run_handler_56
L0630:
    exit_0
L0634:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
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
    actor_place_77         0, -1, 0x194, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op81                   0x15, 4, 0
    sound_play_43          0x6A
    op82                   0x15, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x15, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x24F, 0x7DD
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    op81                   0, 2, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x195, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_set_pose_114     0x15, 1, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L08A0:
    flag_goto_47           L08CC, 0x451, 1
    flag_goto_47           L08CC, 0x461, 0
    set_handler_55         L0A24
    run_handler_56
L08CC:
    flag_goto_47           L0908, 0x451, 1
    flag_goto_47           L0908, 0x461, 1
    flag_goto_47           L0908, 0x462, 0
    set_handler_55         L0A84
    run_handler_56
L0908:
    flag_goto_47           L0944, 0x451, 1
    flag_goto_47           L0944, 0x462, 1
    flag_goto_47           L0944, 0x463, 0
    set_handler_55         L0AE4
    run_handler_56
L0944:
    flag_goto_47           L0980, 0x451, 1
    flag_goto_47           L0980, 0x463, 1
    flag_goto_47           L0980, 0x464, 0
    set_handler_55         L0B44
    run_handler_56
L0980:
    flag_goto_47           L09AC, 0x451, 1
    flag_goto_47           L09AC, 0x464, 1
    set_handler_55         L0BA4
    run_handler_56
L09AC:
    flag_goto_47           L09C8, 0x452, 1
    set_handler_55         L0C04
    run_handler_56
L09C8:
    flag_goto_47           L09F4, 0x453, 1
    flag_goto_47           L09F4, 0x465, 0
    set_handler_55         L0C64
    run_handler_56
L09F4:
    flag_goto_47           L0A20, 0x453, 1
    flag_goto_47           L0A20, 0x465, 1
    set_handler_55         L0CC4
    run_handler_56
L0A20:
    exit_0
L0A24:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x24F, 0xD15
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0A84:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x24F, 0xD16
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0AE4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x24F, 0xD17
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0B44:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x24F, 0xD18
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0BA4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x24F, 0xD19
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C04:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x24F, 0xE9C
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C64:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x24F, 0xF3B
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0CC4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x24F, 0xF3C
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D24:
    flag_goto_47           L0D54, 0x811, 0
    op115                  L0D54, 0, 7, 0
    set_handler_55         L0D58
    run_handler_56
L0D54:
    exit_0
L0D58:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x387, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x811
    op57
    ret_7
L0DFC:
    set_handler_55         L0E0C
    run_handler_56
    exit_0
L0E0C:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3544
    ret_7
L0E64:
    set_handler_55         L0E74
    run_handler_56
    exit_0
L0E74:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L361C
    ret_7
L0ECC:
    set_handler_55         L0EDC
    run_handler_56
    exit_0
L0EDC:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3544
    ret_7
L0F34:
    set_handler_55         L0F44
    run_handler_56
    exit_0
L0F44:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L361C
    ret_7
L0F9C:
    set_handler_55         L0FAC
    run_handler_56
    exit_0
L0FAC:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L36F4
    ret_7
L1004:
    set_handler_55         L1014
    run_handler_56
    exit_0
L1014:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L346C
    ret_7
L106C:
    set_handler_55         L107C
    run_handler_56
    exit_0
L107C:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 9, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L36F4
    ret_7
L10D4:
    set_handler_55         L10E4
    run_handler_56
    exit_0
L10E4:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0xA, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L346C
    ret_7
L113C:
    set_handler_55         L114C
    run_handler_56
    exit_0
L114C:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 0xB, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L36F4
    ret_7
L11A4:
    set_handler_55         L11B4
    run_handler_56
    exit_0
L11B4:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L346C
    ret_7
L120C:
    flag_goto_47           L1228, 0x9C9, 0
    set_handler_55         L122C
    run_handler_56
L1228:
    exit_0
L122C:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 4, 0, 7, 2
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0, -1, 0x1FE, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op141                  L150C, 0x387, 1
    flag_set_45            0x9C9
    op118                  0xF
    actor_set_frame_79     0x13, 6, -1, 0
    sound_play_43          0x6C
    op80                   0x13, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x13, 5, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x12, 2, -1, 0
    sound_play_43          0x61
    op80                   0x12, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x12, 1, -1, 0
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    say_93                 0, 0, 0x759
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L1B18
    obj_destroy_51         0
    warp_70                0x91, 0x1FF, 0
    branch5_5              L15B0
L150C:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x758
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L15B0:
    ret_7
L15B4:
    set_handler_55         L15C0
    exit_0
L15C0:
    call_6                 L1B18
    obj_destroy_51         0
    warp_70                0x99, 0, 0
L15E0:
    set_handler_55         L15EC
    exit_0
L15EC:
    call_6                 L1B18
    obj_destroy_51         0
    warp_70                0x97, 2, 0
L160C:
    set_handler_55         L1618
    exit_0
L1618:
    call_6                 L1B18
    obj_destroy_51         0
    warp_70                0x92, 1, 0
L1638:
    set_handler_55         L1644
    exit_0
L1644:
    op58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x320, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op136                  4, 0
    if_var_goto_21         L1854, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 3, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74B
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L496C
    op83                   0, 0
    op27                   0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op83                   0, 0
    obj_destroy_51         0
    warp_70                0xDB, 1, 0
L1854:
    if_var_goto_21         L18BC, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74A
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L18BC:
    set_handler_55         0
    ret_7
L18C8:
    op158
    op153                  0, 0
    op176
    op57
L18E0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1980, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1960, 0, 0
    op175                  1
    branch5_5              L1968
L1960:
    op175                  0
L1968:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1980:
    wait_frames_11         0
    jump_1                 L18E0
L1990:
    set_handler_55         L199C
    exit_0
L199C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L19E0, 0x77, 1
    goto_10                L19F0
L19E0:
    op57
    set_handler_55         0
    ret_7
L19F0:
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
    spawn_slot_22          0, L49E4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1B18
    flag_goto_47           L1AF0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1AF0:
    flag_goto_47           L1B18, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1B18:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1B34:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1B68:
    set_handler_55         L1B74
    exit_0
L1B74:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2104, 0x65, 1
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
    flag_goto_47           L203C, 0x577, 1
    flag_goto_47           L203C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L203C:
    flag_goto_47           L20DC, 0x453, 0
    flag_goto_47           L2074, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2074:
    flag_goto_47           L209C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L209C:
    flag_goto_47           L20C4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L20C4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L20DC:
    flag_goto_47           L2104, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2104:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L2128:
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
    if_var_goto_21         L2214, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2214:
    if_var_goto_21         L2250, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2250:
    if_var_goto_21         L2348, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L336C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2E74
L2348:
    set_handler_55         0
    ret_7
L2354:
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
    if_var_goto_21         L2440, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2440:
    if_var_goto_21         L2610, 0x5000, -1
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
    spawn_slot_22          0, L33AC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L25E0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L25B8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L25B8:
    flag_goto_47           L25E0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L25E0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2E74
L2610:
    set_handler_55         0
    ret_7
L261C:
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
    if_var_goto_21         L2708, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2708:
    if_var_goto_21         L28D8, 0x5000, -1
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
    spawn_slot_22          0, L33EC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L28A8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2880, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2880:
    flag_goto_47           L28A8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L28A8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2E74
L28D8:
    set_handler_55         0
    ret_7
L28E4:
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
    if_var_goto_21         L29D0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L29D0:
    if_var_goto_21         L2BA0, 0x5000, -1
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
    spawn_slot_22          0, L342C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2B70, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2B48, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2B48:
    flag_goto_47           L2B70, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2B70:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2E74
L2BA0:
    set_handler_55         0
    ret_7
L2BAC:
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
    if_var_goto_21         L2C98, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2C98:
    if_var_goto_21         L2E68, 0x5000, -1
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
    spawn_slot_22          0, L342C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2E38, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2E10, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2E10:
    flag_goto_47           L2E38, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2E38:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2E74
L2E68:
    set_handler_55         0
    ret_7
L2E74:
    op19                   1, 0
    op97
    if_var_goto_21         L2EAC, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2EAC:
    if_var_goto_21         L2ED4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2ED4:
    op153                  0, 0
    if_var_goto_21         L2F20, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2F20:
    if_var_goto_21         L2F80, 1, 0
    flag_goto_47           L2F58, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2F58:
    flag_goto_47           L2F80, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2F80:
    if_var_goto_21         L2FA8, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2FA8:
    if_var_goto_21         L2FD0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2FD0:
    if_var_goto_21         L2FF8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2FF8:
    if_var_goto_21         L3020, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3020:
    if_var_goto_21         L3048, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3048:
    if_var_goto_21         L3070, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3070:
    if_var_goto_21         L3098, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3098:
    if_var_goto_21         L30C0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L30C0:
    if_var_goto_21         L30E8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L30E8:
    if_var_goto_21         L3110, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3110:
    if_var_goto_21         L3138, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3138:
    if_var_goto_21         L3160, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3160:
    if_var_goto_21         L3188, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3188:
    if_var_goto_21         L31B0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L31B0:
    if_var_goto_21         L31D8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L31D8:
    if_var_goto_21         L3200, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3200:
    if_var_goto_21         L3228, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L3228:
    if_var_goto_21         L3250, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L3250:
    if_var_goto_21         L3278, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3278:
    if_var_goto_21         L32A0, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L32A0:
    if_var_goto_21         L32C8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L32C8:
    if_var_goto_21         L32F0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L32F0:
    if_var_goto_21         L3318, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L3318:
    if_var_goto_21         L3340, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L3340:
    if_var_goto_21         L3368, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3368:
    ret_7
L336C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L33AC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L33EC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L342C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L346C:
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
L3544:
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
L361C:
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
L36F4:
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
L37CC:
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
L38A4:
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
L397C:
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
L3A54:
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
L3B2C:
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
L3C04:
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
L3CDC:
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
L3DB4:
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
L3E8C:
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
L4020:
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
L41B4:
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
    spawn_slot_22          0, L42B0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L42B0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L42EC:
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
    spawn_slot_22          0, L43E8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L43E8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4424:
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
    spawn_slot_22          0, L468C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L468C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L46C8:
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
    spawn_slot_22          0, L4930
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4930:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L496C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L49A8:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L49E4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4A34:
    exit_0
.data
; data tables
    .word 0x600322, 0x3210060, 0x780090, 0x780320, 0x258006C, 0x1D00200, 0x25801FF, 0x1FE008C
    .word 0x800240, 0x27001F5, 0x1F40078, 0x780230, 0x1300195, 0x1940268, 0x2780150, 0x1900193
    .word 0x1920298, 0x2880170, 0x1000191, 0x1900250, 0x2800160, 0x258012C, 0xE02AC, 0x6C0078
    .word 0x60000D, 0xC0060, 0x880120, 0x130000B, 0xA0050, 0x13000D0, 0xE00009, 0x800F8
    .word 0x2380140, 0x1500007, 0x60200, 0x16801E0, 0x1D00005, 0x40130, 0xD001B0, 0x1A00003
    .word 0x20098, 0x1780050, 0x2700001, 0x2B8, 0x6002A0, 0x320FFFF, 0x700060, 0x600080
    .word 0x680090, 0x780070, 0x1500010, 0x1600268, 0x1400270, 0x1300280, 0xF0278, 0x2880190
    .word 0x2980170, 0x2900160, 0x2800180, 0x90000E, 0x700068, 0x600078, 0x800070, 0xD0060
    .word 0x800260, 0x900240, 0x880230, 0x780250, 0x120000C, 0x1300080, 0x1200088, 0x1100090
    .word 0xB0088, 0x480130, 0x500140, 0x580130, 0x500120, 0xD0000A, 0xE00128, 0xD00130
    .word 0xC00138, 0x90130, 0xF000E0, 0xF800F0, 0x10000E0, 0xF800D0, 0x1400008, 0x1500230
    .word 0x1400238, 0x1300240, 0x70238, 0x1F80150, 0x2000160, 0x2080150, 0x2000140, 0x1E00006
    .word 0x1F00160, 0x1E00168, 0x1D00170, 0x50168, 0x12801D0, 0x13001E0, 0x13801D0, 0x13001C0
    .word 0x1B00004, 0x1C000C8, 0x1B000D0, 0x1A000D8, 0x300D0, 0x9001A0, 0x9801B0, 0xA001A0
    .word 0x980190, 0x500002, 0x310188, 0x100198, 0x300188, 0x10178, 0x2D002C0, 0x2E002A1
    .word 0x2D00280, 0x2C002A0, 0x2F00000, 0x2D10048, 0x2B00058, 0x2D00048, 0xFFFF0038
