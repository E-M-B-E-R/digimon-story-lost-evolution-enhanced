; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x52BC, 0x5330, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x103, 0, 0
    op41                   0x1B
    stage_trigger_99       -1, L23EC
    call_6                 L0138
    call_6                 L0084
    op54                   4, 0, 0
    call_6                 L23B8
    goto_10                L214C
L0084:
    flag_goto_47           L0134, 0x57E, 1
    flag_goto_47           L0134, 0x57F, 0
    actor_spawn_53         0x66, 0, 9, 0x185, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x186, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, 0, 0xB, 0x187, 1, 0, 7, 2, 0, 0, 0
L0134:
    ret_7
L0138:
    op52                   2, L20F4, 1, 0
    op52                   3, L2120, 1, 0
    op52                   4, L0178, 1, 0
    ret_7
L0178:
    flag_goto_47           L01A4, 0x57E, 1
    flag_goto_47           L01A4, 0x57F, 0
    set_handler_55         L01A8
    run_handler_56
L01A4:
    exit_0
L01A8:
    flag_set_45            0x57D
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0xA, 3, -1, 0
    op19                   0, 0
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
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8C3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8C4
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8C5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   9, 3, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x8C6
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x8C7
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8C8
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8C9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8CA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8CB
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8CC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0, 0x38, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8CD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8CE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8CF
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x8D0
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8D1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 2, 0
    op81                   0xB, 2, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8D2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x3A, -1, 0
    wait_frames_11         0x3C
    sound_play_43          0xA
    op97
    op105
    op101                  0x242, 0x241, -1, -1, 0x243
    op103                  0x27
    op104                  7
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    draw_68                1, 0, 0x10, 0
    op98
    actor_set_pose_114     0, 1, 1, 0
    actor_set_pose_114     0xA, 1, 5, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_goto_47           L1528, 0x64, 1
    flag_set_45            0x580
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8D3
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8D4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8D5
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8D6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   9, 3, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x8D7
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 1, 0
    spawn_slot_22          0, L1FCC
    wait_frames_11         0xB4
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x8D8
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xB, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L20B8
    op83                   0xB, 0
    op27                   1
    wait_frames_11         0xF
    camera_set_72          0xB2, 0x8A, 0x1800, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8D9
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L20B8
    op83                   0xA, 0
    op27                   1
    wait_frames_11         0xF
    camera_set_72          0x90, 0x70, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8DA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x361, 1
    say_93                 0, 0, 0x8DB
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8DC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_set_72          0xB2, 0xC8, 0x2000, 0
    wait_camera_73         0
    actor_place_77         9, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_place_77         9, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L20B8
    op83                   9, 0
    op27                   1
    wait_frames_11         0xF
    op19                   0, 2
    wait_frames_11         0xB4
    op26                   0
    camera_set_72          0x90, 0x70, 0x1800, 0
    wait_camera_73         0
    op81                   0, 4, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x8DD
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    op83                   0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0xA, 1, 0, 0x12
    say_93                 0, 0, 0x8DE
    textbox_close_92
L1528:
    flag_goto_47           L1E74, 0x65, 1
    flag_set_45            0x580
    op81                   0, 1, 0
    sound_play_43          0x6A
    op82                   0, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8DF
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8E0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8E1
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8E2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   9, 3, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x8E3
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 1, 0
    spawn_slot_22          0, L1FCC
    wait_frames_11         0xB4
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x8E4
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xB, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L20B8
    op83                   0xB, 0
    op27                   1
    wait_frames_11         0xF
    camera_set_72          0xB2, 0x8A, 0x1800, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x8E5
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L20B8
    op83                   0xA, 0
    op27                   1
    wait_frames_11         0xF
    camera_set_72          0x90, 0x70, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8E6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x361, 1
    say_93                 0, 0, 0x8E7
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x8E8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_set_72          0xB2, 0xC8, 0x2000, 0
    wait_camera_73         0
    actor_place_77         9, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_place_77         9, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L20B8
    op83                   9, 0
    op27                   1
    wait_frames_11         0xF
    op19                   0, 2
    wait_frames_11         0xB4
    op26                   0
    camera_set_72          0x90, 0x70, 0x1800, 0
    wait_camera_73         0
    op81                   0, 4, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x8E9
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    op83                   0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0xA, 1, 0, 0x12
    say_93                 0, 0, 0x8EA
    textbox_close_92
L1E74:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_destroy_51         0
    draw_68                0, 0, 0x85, 0
    op41                   -1
    op41                   0x2F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    wait_frames_11         0x78
L1ED8:
    op13                   L1EEC, 1
    branch2_2              L1F1C
L1EEC:
    touch_112              L1F0C, 0, 0, 0x100, 0xC0
    branch2_2              L1F1C
L1F0C:
    wait_frames_11         0
    jump_1                 L1ED8
L1F1C:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op88                   3, 0
    flag_clear_46          0x577
    flag_clear_46          0x578
    flag_clear_46          0x57A
    flag_clear_46          0x57C
    flag_clear_46          0x57D
    flag_clear_46          0x57E
    flag_clear_46          0x57F
    flag_clear_46          0x580
    flag_clear_46          0x586
    flag_clear_46          0x58C
    flag_clear_46          0x58D
    draw_68                1, 0, -1, 0
    draw_68                0, 0, -1, 0
    op41                   -1
    exit_0
L1FCC:
    obj_create_59          0, 0x9D9, 1, 0x1EE, 0xC8, 0xF, 0, 0x5A, 2, 0
    sound_play_43          0x6F
L2000:
    op29                   0, 0
    if_var_goto_21         L2050, 0, 0
    op63                   0x130, 0x128, 0x2000
    op65
    op60                   0, 0
    sound_play_43          0x277F
    op28                   0, 1
L2050:
    if_var_goto_21         L2060, 0, 1
L2060:
    if_var_goto_21         L20A4, 0, 2
    op60                   2, 1
    sound_play_43          0x6F
    op63                   0x88, 0x17C, 0x2000
    op65
    sound_play_43          0x277F
    op100
L20A4:
    wait_frames_11         0
    jump_1                 L2000
L20B4:
    ret_7
L20B8:
    obj_create_128         0, 0x9D5, 0, 0x6A, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L20F4:
    set_handler_55         L2100
    exit_0
L2100:
    call_6                 L239C
    obj_destroy_51         0
    warp_70                0x15C, 3, 0
L2120:
    set_handler_55         L212C
    exit_0
L212C:
    call_6                 L239C
    obj_destroy_51         0
    warp_70                0x15C, 2, 0
L214C:
    op158
    op153                  0, 0
    op176
    op57
L2164:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2204, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L21E4, 0, 0
    op175                  1
    branch5_5              L21EC
L21E4:
    op175                  0
L21EC:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2204:
    wait_frames_11         0
    jump_1                 L2164
L2214:
    set_handler_55         L2220
    exit_0
L2220:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2264, 0x77, 1
    goto_10                L2274
L2264:
    op57
    set_handler_55         0
    ret_7
L2274:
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
    spawn_slot_22          0, L5268
    wait_frames_11         0x5A
    op26                   0
    call_6                 L239C
    flag_goto_47           L2374, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2374:
    flag_goto_47           L239C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L239C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L23B8:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L23EC:
    set_handler_55         L23F8
    exit_0
L23F8:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2988, 0x65, 1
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
    flag_goto_47           L28C0, 0x577, 1
    flag_goto_47           L28C0, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L28C0:
    flag_goto_47           L2960, 0x453, 0
    flag_goto_47           L28F8, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L28F8:
    flag_goto_47           L2920, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2920:
    flag_goto_47           L2948, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2948:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2960:
    flag_goto_47           L2988, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2988:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L29AC:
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
    if_var_goto_21         L2A98, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2A98:
    if_var_goto_21         L2AD4, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2AD4:
    if_var_goto_21         L2BCC, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3BF0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L36F8
L2BCC:
    set_handler_55         0
    ret_7
L2BD8:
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
    if_var_goto_21         L2CC4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2CC4:
    if_var_goto_21         L2E94, 0x5000, -1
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
    spawn_slot_22          0, L3C30
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2E64, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2E3C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2E3C:
    flag_goto_47           L2E64, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2E64:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L36F8
L2E94:
    set_handler_55         0
    ret_7
L2EA0:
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
    if_var_goto_21         L2F8C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2F8C:
    if_var_goto_21         L315C, 0x5000, -1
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
    spawn_slot_22          0, L3C70
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L312C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3104, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3104:
    flag_goto_47           L312C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L312C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L36F8
L315C:
    set_handler_55         0
    ret_7
L3168:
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
    if_var_goto_21         L3254, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3254:
    if_var_goto_21         L3424, 0x5000, -1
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
    spawn_slot_22          0, L3CB0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L33F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L33CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L33CC:
    flag_goto_47           L33F4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L33F4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L36F8
L3424:
    set_handler_55         0
    ret_7
L3430:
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
    if_var_goto_21         L351C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L351C:
    if_var_goto_21         L36EC, 0x5000, -1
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
    spawn_slot_22          0, L3CB0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L36BC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3694, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3694:
    flag_goto_47           L36BC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L36BC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L36F8
L36EC:
    set_handler_55         0
    ret_7
L36F8:
    op19                   1, 0
    op97
    if_var_goto_21         L3730, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3730:
    if_var_goto_21         L3758, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3758:
    op153                  0, 0
    if_var_goto_21         L37A4, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L37A4:
    if_var_goto_21         L3804, 1, 0
    flag_goto_47           L37DC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L37DC:
    flag_goto_47           L3804, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3804:
    if_var_goto_21         L382C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L382C:
    if_var_goto_21         L3854, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3854:
    if_var_goto_21         L387C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L387C:
    if_var_goto_21         L38A4, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L38A4:
    if_var_goto_21         L38CC, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L38CC:
    if_var_goto_21         L38F4, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L38F4:
    if_var_goto_21         L391C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L391C:
    if_var_goto_21         L3944, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L3944:
    if_var_goto_21         L396C, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L396C:
    if_var_goto_21         L3994, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3994:
    if_var_goto_21         L39BC, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L39BC:
    if_var_goto_21         L39E4, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L39E4:
    if_var_goto_21         L3A0C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3A0C:
    if_var_goto_21         L3A34, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3A34:
    if_var_goto_21         L3A5C, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3A5C:
    if_var_goto_21         L3A84, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3A84:
    if_var_goto_21         L3AAC, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L3AAC:
    if_var_goto_21         L3AD4, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L3AD4:
    if_var_goto_21         L3AFC, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3AFC:
    if_var_goto_21         L3B24, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L3B24:
    if_var_goto_21         L3B4C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3B4C:
    if_var_goto_21         L3B74, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3B74:
    if_var_goto_21         L3B9C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L3B9C:
    if_var_goto_21         L3BC4, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L3BC4:
    if_var_goto_21         L3BEC, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3BEC:
    ret_7
L3BF0:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3C30:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3C70:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3CB0:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3CF0:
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
L3DC8:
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
L3EA0:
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
L3F78:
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
L4050:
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
L4128:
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
L4200:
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
L42D8:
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
L43B0:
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
L4488:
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
L4560:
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
L4638:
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
L4710:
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
L48A4:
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
L4A38:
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
    spawn_slot_22          0, L4B34
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4B34:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4B70:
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
    spawn_slot_22          0, L4C6C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4C6C:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4CA8:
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
    spawn_slot_22          0, L4F10
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4F10:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4F4C:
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
    spawn_slot_22          0, L51B4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L51B4:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L51F0:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L522C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5268:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L52B8:
    exit_0
.data
; data tables
    .word 0x1300072, 0x7100F0, 0x1200060, 0x800070, 0x6F0130, 0x11000C0, 0xB0006E, 0x6D0108
    .word 0x17C0088, 0x1F0006C, 0x6B00C8, 0xD00120, 0x130006A, 0x690128, 0x1480170, 0x1D00068
    .word 0x670118, 0xD00140, 0x1300066, 0x6500C8, 0xD80110, 0xF00064, 0xE8, 0x5001E0
    .word 0x2A00001, 0x200D0, 0x1200060, 0x600003, 0xFFFF0090, 0xF00004, 0xD000F8, 0xE000E8
    .word 0x10000E0, 0xF0, 0x380230, 0x480211, 0x3801F0, 0x280210, 0x2F00001, 0x2D100B8
    .word 0x2B000C8, 0x2D000B8, 0x200A8, 0x1080050, 0x1180031, 0x1080010, 0xF80030, 0x500003
    .word 0x310078, 0x100088, 0x300078, 0xFFFF0068
