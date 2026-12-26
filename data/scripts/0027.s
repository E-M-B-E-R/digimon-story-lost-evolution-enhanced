; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3E74, 0x3EAC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x1F, 0, 0
    op41                   0x14
    op69                   L0DCC
    stage_trigger_99       -1, L0FA4
    call_6                 L01D0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0F70
    goto_10                L0D04
L008C:
    flag_goto_47           L00CC, 0x631, 1
    actor_spawn_53         0x190, L0224, 0x12, 0x1BE, 3, 1, 7, 2, 0, 0, 0
L00CC:
    flag_goto_47           L010C, 0x6D1, 1
    actor_spawn_53         0x191, L04DC, 0x13, 0x1DE, 5, 1, 7, 2, 0, 0, 0
L010C:
    flag_goto_47           L014C, 0x6FB, 1
    actor_spawn_53         0x192, L0794, 0x14, 0x1EB, 3, 1, 7, 2, 0, 0, 0
L014C:
    flag_goto_47           L018C, 0x791, 1
    actor_spawn_53         0x193, L09C0, 0x15, 0x215, 5, 1, 7, 2, 0, 0, 0
L018C:
    flag_goto_47           L01CC, 0x7D1, 0
    actor_spawn_53         0x258, L0AD4, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L01CC:
    ret_7
L01D0:
    op52                   0, L0BAC, 1, 0
    op52                   1, L0C80, 1, 0
    op52                   2, L0CAC, 1, 0
    op52                   3, L0CD8, 1, 0
    ret_7
L0224:
    flag_goto_47           L0240, 0xB7B, 0
    set_handler_55         L02F4
    run_handler_56
L0240:
    flag_goto_47           L026C, 0x450, 1
    flag_goto_47           L026C, 0xB7B, 1
    set_handler_55         L035C
    run_handler_56
L026C:
    flag_goto_47           L0298, 0x451, 1
    flag_goto_47           L0298, 0xB7B, 1
    set_handler_55         L03BC
    run_handler_56
L0298:
    flag_goto_47           L02C4, 0x452, 1
    flag_goto_47           L02C4, 0xB7B, 1
    set_handler_55         L041C
    run_handler_56
L02C4:
    flag_goto_47           L02F0, 0x453, 1
    flag_goto_47           L02F0, 0xB7B, 1
    set_handler_55         L047C
    run_handler_56
L02F0:
    exit_0
L02F4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BE, 0xC29
    textbox_close_92
    flag_set_45            0xB7B
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L035C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BE, 0xC2A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L03BC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BE, 0xC9F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L041C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BE, 0xE87
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L047C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BE, 0xF05
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L04DC:
    flag_goto_47           L04F8, 0xB7F, 0
    set_handler_55         L05AC
    run_handler_56
L04F8:
    flag_goto_47           L0524, 0x450, 1
    flag_goto_47           L0524, 0xB7F, 1
    set_handler_55         L0614
    run_handler_56
L0524:
    flag_goto_47           L0550, 0x451, 1
    flag_goto_47           L0550, 0xB7F, 1
    set_handler_55         L0674
    run_handler_56
L0550:
    flag_goto_47           L057C, 0x452, 1
    flag_goto_47           L057C, 0xB7F, 1
    set_handler_55         L06D4
    run_handler_56
L057C:
    flag_goto_47           L05A8, 0x453, 1
    flag_goto_47           L05A8, 0xB7F, 1
    set_handler_55         L0734
    run_handler_56
L05A8:
    exit_0
L05AC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DE, 0xC2B
    textbox_close_92
    flag_set_45            0xB7F
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0614:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DE, 0xC2C
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0674:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DE, 0xCA0
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L06D4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DE, 0xE88
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0734:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DE, 0xF06
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0794:
    flag_goto_47           L07B0, 0xB85, 0
    set_handler_55         L0838
    run_handler_56
L07B0:
    flag_goto_47           L07DC, 0x451, 1
    flag_goto_47           L07DC, 0xB85, 1
    set_handler_55         L08A0
    run_handler_56
L07DC:
    flag_goto_47           L0808, 0x452, 1
    flag_goto_47           L0808, 0xB85, 1
    set_handler_55         L0900
    run_handler_56
L0808:
    flag_goto_47           L0834, 0x453, 1
    flag_goto_47           L0834, 0xB85, 1
    set_handler_55         L0960
    run_handler_56
L0834:
    exit_0
L0838:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1EB, 0xCA1
    textbox_close_92
    flag_set_45            0xB85
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L08A0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1EB, 0xCA2
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0900:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1EB, 0xE89
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0960:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1EB, 0xF07
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L09C0:
    flag_goto_47           L09DC, 0xB8E, 0
    set_handler_55         L0A0C
    run_handler_56
L09DC:
    flag_goto_47           L0A08, 0x453, 1
    flag_goto_47           L0A08, 0xB8E, 1
    set_handler_55         L0A74
    run_handler_56
L0A08:
    exit_0
L0A0C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x215, 0xF08
    textbox_close_92
    flag_set_45            0xB8E
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0A74:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x215, 0xF09
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0AD4:
    flag_goto_47           L0B04, 0x7D1, 0
    op115                  L0B04, 0, 0xC1, 0
    set_handler_55         L0B08
    run_handler_56
L0B04:
    exit_0
L0B08:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0, 3
    say_93                 0, 0, 0x7E8
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7D1
    op57
    ret_7
L0BAC:
    flag_goto_47           L0BC4, 0x44E, 1
    set_handler_55         L0C40
L0BC4:
    flag_goto_47           L0BDC, 0x44F, 1
    set_handler_55         L0C60
L0BDC:
    flag_goto_47           L0BF4, 0x450, 1
    set_handler_55         L0C60
L0BF4:
    flag_goto_47           L0C0C, 0x451, 1
    set_handler_55         L0C60
L0C0C:
    flag_goto_47           L0C24, 0x452, 1
    set_handler_55         L0C60
L0C24:
    flag_goto_47           L0C3C, 0x453, 1
    set_handler_55         L0C40
L0C3C:
    exit_0
L0C40:
    call_6                 L0F54
    obj_destroy_51         0
    warp_70                0x14, 2, 0
L0C60:
    call_6                 L0F54
    obj_destroy_51         0
    warp_70                0x17, 2, 0
L0C80:
    set_handler_55         L0C8C
    exit_0
L0C8C:
    call_6                 L0F54
    obj_destroy_51         0
    warp_70                0x2D, 1, 0
L0CAC:
    set_handler_55         L0CB8
    exit_0
L0CB8:
    call_6                 L0F54
    obj_destroy_51         0
    warp_70                0x1C, 0, 0
L0CD8:
    set_handler_55         L0CE4
    exit_0
L0CE4:
    call_6                 L0F54
    obj_destroy_51         0
    warp_70                0x1C, 1, 0
L0D04:
    op158
    op153                  0, 0
    op176
    op57
L0D1C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0DBC, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0D9C, 0, 0
    op175                  1
    branch5_5              L0DA4
L0D9C:
    op175                  0
L0DA4:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0DBC:
    wait_frames_11         0
    jump_1                 L0D1C
L0DCC:
    set_handler_55         L0DD8
    exit_0
L0DD8:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0E1C, 0x77, 1
    goto_10                L0E2C
L0E1C:
    op57
    set_handler_55         0
    ret_7
L0E2C:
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
    spawn_slot_22          0, L3E20
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0F54
    flag_goto_47           L0F2C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0F2C:
    flag_goto_47           L0F54, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0F54:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0F70:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0FA4:
    set_handler_55         L0FB0
    exit_0
L0FB0:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1540, 0x65, 1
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
    flag_goto_47           L1478, 0x577, 1
    flag_goto_47           L1478, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1478:
    flag_goto_47           L1518, 0x453, 0
    flag_goto_47           L14B0, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L14B0:
    flag_goto_47           L14D8, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L14D8:
    flag_goto_47           L1500, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1500:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1518:
    flag_goto_47           L1540, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1540:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1564:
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
    if_var_goto_21         L1650, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1650:
    if_var_goto_21         L168C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L168C:
    if_var_goto_21         L1784, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L27A8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L22B0
L1784:
    set_handler_55         0
    ret_7
L1790:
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
    if_var_goto_21         L187C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L187C:
    if_var_goto_21         L1A4C, 0x5000, -1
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
    spawn_slot_22          0, L27E8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1A1C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L19F4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L19F4:
    flag_goto_47           L1A1C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1A1C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L22B0
L1A4C:
    set_handler_55         0
    ret_7
L1A58:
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
    if_var_goto_21         L1B44, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B44:
    if_var_goto_21         L1D14, 0x5000, -1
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
    spawn_slot_22          0, L2828
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1CE4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1CBC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1CBC:
    flag_goto_47           L1CE4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1CE4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L22B0
L1D14:
    set_handler_55         0
    ret_7
L1D20:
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
    if_var_goto_21         L1E0C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E0C:
    if_var_goto_21         L1FDC, 0x5000, -1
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
    spawn_slot_22          0, L2868
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1FAC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1F84, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1F84:
    flag_goto_47           L1FAC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1FAC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L22B0
L1FDC:
    set_handler_55         0
    ret_7
L1FE8:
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
    if_var_goto_21         L20D4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L20D4:
    if_var_goto_21         L22A4, 0x5000, -1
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
    spawn_slot_22          0, L2868
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2274, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L224C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L224C:
    flag_goto_47           L2274, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2274:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L22B0
L22A4:
    set_handler_55         0
    ret_7
L22B0:
    op19                   1, 0
    op97
    if_var_goto_21         L22E8, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L22E8:
    if_var_goto_21         L2310, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2310:
    op153                  0, 0
    if_var_goto_21         L235C, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L235C:
    if_var_goto_21         L23BC, 1, 0
    flag_goto_47           L2394, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2394:
    flag_goto_47           L23BC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L23BC:
    if_var_goto_21         L23E4, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L23E4:
    if_var_goto_21         L240C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L240C:
    if_var_goto_21         L2434, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2434:
    if_var_goto_21         L245C, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L245C:
    if_var_goto_21         L2484, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2484:
    if_var_goto_21         L24AC, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L24AC:
    if_var_goto_21         L24D4, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L24D4:
    if_var_goto_21         L24FC, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L24FC:
    if_var_goto_21         L2524, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2524:
    if_var_goto_21         L254C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L254C:
    if_var_goto_21         L2574, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2574:
    if_var_goto_21         L259C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L259C:
    if_var_goto_21         L25C4, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L25C4:
    if_var_goto_21         L25EC, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L25EC:
    if_var_goto_21         L2614, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2614:
    if_var_goto_21         L263C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L263C:
    if_var_goto_21         L2664, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2664:
    if_var_goto_21         L268C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L268C:
    if_var_goto_21         L26B4, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L26B4:
    if_var_goto_21         L26DC, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L26DC:
    if_var_goto_21         L2704, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2704:
    if_var_goto_21         L272C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L272C:
    if_var_goto_21         L2754, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2754:
    if_var_goto_21         L277C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L277C:
    if_var_goto_21         L27A4, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L27A4:
    ret_7
L27A8:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L27E8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2828:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2868:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L28A8:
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
L2980:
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
L2A58:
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
L2B30:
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
L2C08:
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
L2CE0:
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
L2DB8:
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
L2E90:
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
L2F68:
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
L3040:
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
L3118:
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
L31F0:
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
L32C8:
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
L345C:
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
L35F0:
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
    spawn_slot_22          0, L36EC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L36EC:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3728:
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
    spawn_slot_22          0, L3824
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3824:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3860:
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
    spawn_slot_22          0, L3AC8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3AC8:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3B04:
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
    spawn_slot_22          0, L3D6C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3D6C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3DA8:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3DE4:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3E20:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E70:
    exit_0
.data
; data tables
    .word 0x1300193, 0x19200A8, 0x1700060, 0x2B00191, 0x1900118, 0xF00080, 0x1600258, 0x20050
    .word 0xA002A0, 0x2900003, 0x101A8, 0x480230, 0x700000, 0xFFFF0048, 0x600000, 0x410030
    .word 0x200040, 0x400030, 0x10020, 0x300280, 0x400261, 0x300240, 0x200260, 0x2F00002
    .word 0x2D100B8, 0x2B000C8, 0x2D000B8, 0x300A8, 0x1C002E0, 0x1D002C1, 0x1C002A0, 0x1B002C0
    .byte 0xFF, 0xFF
