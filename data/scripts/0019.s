; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x7D60, 0x7E70, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    map_load_50            0, 0x17, 0, 0
    music_play_41          0x16    ;= "bm202: Angler Tunnel"
    menu_script_69         L4CB8
    if_flag_47             L006C, 0x48D, 0
    if_flag_47             L006C, 0x44E, 1    ;= "story part 1"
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
    actor_place_at_75      0xD, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xD, 0
    actor_spawn_53         0x87, 0, 0xE, 0x185, 5, 0, 7, 2, 0, 0, 0
    actor_place_at_75      0xE, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xE, 0
    actor_spawn_53         0x80, 0, 0xF, 0x186, 5, 0, 7, 2, 0, 0, 0
    actor_place_at_75      0xF, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xF, 0
    var_set_19             0, 0
    var_set_19             1, 0
    var_set_19             2, 0
    var_set_19             3, 0
    var_set_19             4, 0
    var_set_19             6, 0
    var_set_19             7, 0
    spawn_slot_22          0, L3DA4
    spawn_slot_22          7, L4BA0
    spawn_slot_22          2, L4054
    flag_set_45            0x48D
    control_off_58
    camera_set_72          0, 0, 0, 0
    image_show_68          1, 3, 9, 0
    image_show_68          1, 2, 0xA, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x19    ;= "B...big bro! Be careful, it could be dangerous...!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x1A    ;= "Hey, Hiroyuki... W-what on earth is that?"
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
    say_93                 9, 0x181, 0x1B    ;= "Heh heh heh. What do you mean? It's clearly a fallen star!"
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x1C    ;= "...Isn't that right, ^P?"
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x1D    ;= "...No way, I'm pretty certain it's anything but that... H-how can you be so excited in a situation like this, anyway?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0x1E    ;= "What do you mean?! Relax, Asuka. Just think of the possibilities!"
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xA, 2, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xC, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x1F    ;= "You're the last person I want to hear that from..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x20    ;= "Dinosaur! Dinosaur! Dinosaur!"
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    actor_emote_81         8, 6, 0
    actor_emote_81         0xA, 6, 0
    actor_emote_81         0xC, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x21    ;= "What are you going on about? Have you finally lost your mind?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x22    ;= "No, I think he's making a wish right now. My brother's been completely obsessed with dinosaurs, recently."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x23    ;= "I see... so that's why he was so excited about this whole thing. Falling into bushes and ditches, now he's fallen for dinosaurs... Well, I guess we could probably find a fossil or two around here..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x24    ;= "But a real life living, breathing dinosaur would be amazing...! T-rex! T-rex! T-rex! Allosaurus! Allosaurus! Allosaurus!"
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x25    ;= "H-hey, if your wish really does come true... Wouldn't you just end up becoming a snack for those dinosaurs...?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_emote_81         9, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xA, 0x2B, -1, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x26    ;= "Plus, doesn't this look more like a spaceship than a star?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x27    ;= "Oh! That'd be amazing too! Awesome! Aliens! Come on out, aliens!!"
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    music_play_41          -1    ;= "stop"
    var_set_19             0, 1
    actor_emote_81         0xC, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xC, 1, 5, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x28    ;= "...Hold on, what was that? I'm pretty sure I heard a noise from those bushes over there..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    var_set_19             0, 1
    actor_emote_81         8, 4, 0
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    actor_emote_81         0xB, 4, 0
    actor_emote_81         0xC, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0x3C
    music_play_41          0x32    ;= "bm505"
    actor_place_at_75      0xD, 0x1E, 0x40, 0x98, 0, 0
    actor_set_frame_79     0xD, 0x28, -1, 0
    wait_actor_idle_78     0xD, 0
    wait_frames_11         0x1E
    actor_place_77         0xD, 0x28, 0x83, 0x4CD, 0
    actor_set_frame_79     0xD, 0x28, -1, 0
    wait_actor_idle_78     0xD, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xD, 0x29, -1, 0
    actor_wait_anim_80     0xD, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xD, 0x2A, -1, 0
    actor_wait_anim_80     0xD, 0
    wait_frames_11         0x3C
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x29    ;= "W-whoa?!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x2A    ;= "It's a... dinosaur?!"
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x2B    ;= "...You're kidding me?!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x2C    ;= "Look! It's got fangs! And claws! That means it must be a carnivore! Whoa! This is incredible! Wishing on a star really does work!"
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x182, 0x2D    ;= "The only thing that's incredible is how stupid you are! W-w-why did you even wish for something like this?! It's gonna eat us for sure if we go near it!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_place_77         0xD, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 5, 0
    say_93                 0xA, 0x184, 0x2E    ;= "But wait a minute, doesn't it look a bit... ...Squishy... for a dinosaur?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 5, 0
    actor_place_77         0xA, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_frame_79     0xD, 0x2A, -1, 0
    actor_wait_anim_80     0xD, 0
    actor_emote_81         0xB, 5, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x183, 0x2F    ;= "It's kinda cute..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_emote_81         0xB, 5, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_place_77         0xC, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x30    ;= "Wait, Yui! Be careful, it might bite!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x31    ;= "Nice to meet ya. My name's Agumon!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x32    ;= "... It talks?!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x33    ;= "Ummmmm... Have you seen a Tamer anywhere around here?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x34    ;= "I have to get over the shock of a talking dinosaur first, let alone one that's asking us questions... Maybe you could you explain to us what exactly a Tamer is?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x35    ;= "They're humans who raise us Digimon. According to this Digivice, a Tamer should be around here."
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x183, 0x36    ;= "What will you do when you find a Tamer?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x37    ;= "I'll ask 'em to raise me! Without a Tamer, we Digimon can't grow big and strong! That's why I'm here, looking for a Tamer who can raise me!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x183, 0x38    ;= "Doesn't that sound similar to looking for a mother...? For such a cute little guy, you sure are clever!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_frame_79     0xD, 0x2B, -1, 0
    actor_wait_anim_80     0xD, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xD, 3, 1, 0
    sound_play_43          0x60    ;= "se328"
    sound_wait_44          0x60    ;= "se328"
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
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
    music_play_41          -1    ;= "stop"
    var_set_19             2, 1
    wait_frames_11         0x78
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x184, 0x39    ;= "Whoa...! Did that thing just open up?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x3A    ;= "Does that mean something's about to come out?! ...Oh, I get it now! That must be the Tamer you were talking about earlier, right?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x3B    ;= "The ones in there ARE Tamers, yes, but... ... Those people are bad guys! I'm not looking for someone who's like that... Uhhh... How about we leave the details for later! At this rate, we'll be spotted! Everyone needs to hide...!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xD, 3, 7, 0
    music_play_41          0x2D    ;= "bm500"
    actor_place_at_75      0xE, 5, 0x50, 0x50, 0, 0
    wait_actor_idle_78     0xE, 0
    actor_set_frame_79     0xE, 6, -1, 0
    actor_place_77         0xE, -1, 0x7D, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 1, 1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x3C    ;= "Then we should probably run, shouldn't we...?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 3, 0
    actor_place_77         0xA, -1, 0x65, 0x2000, 0
    wait_frames_11         0xF
    actor_place_77         0xB, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        0xB, 0
    wait_frames_11         0x14
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 1, 0
    say_93                 0xE, 0x185, 0x3D    ;= "Give it up, Dos! Just leave the ship be. If it's not gonna work, then there's no point fussin' over it. Just hurry up and detach the escape pod!"
    textbox_close_92
    actor_set_pose_114     0xE, 1, 1, 0
    actor_place_at_75      0xF, 5, 0x50, 0x50, 0, 0
    wait_actor_idle_78     0xF, 0
    actor_place_77         0xF, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xF, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x186, 0x3E    ;= "Yeah, yeah, just wait a moment, Uno... I can't detach it immediately. After that explosion, the data's gotten all messed up, it seems. Good grief... But the ship's hatch is still opening, isn't it? I wonder why...?"
    textbox_close_92
    actor_set_pose_114     0xF, 1, 5, 0
    actor_set_frame_79     0xE, 0x28, -1, 0
    actor_wait_anim_80     0xE, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 1, 0
    say_93                 0xE, 0x185, 0x3F    ;= "As if I'd know. Just hurry up and do what you need to. If we continue wastin' time here, we won't be able to get back."
    actor_set_pose_114     0xF, 1, 1, 0
    say_93                 0xE, 0x185, 0x40    ;= "Tres! ...Tres! ...TRES!!! Do you hear me!? What're you doing dawdling around in there? If you don't hurry up and get out here... You'll get left behind, along with that Digimon!"
    textbox_close_92
    actor_set_pose_114     0xE, 1, 1, 0
    actor_emote_81         0xD, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x41    ;= "Left behind...?! They're planning to leave a Digimon here in this world?!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    actor_emote_81         0xE, 1, 0
    actor_emote_81         0xF, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xE, 0
    actor_wait_emote_82    0xF, 0
    actor_set_pose_114     0xF, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x186, 0x42    ;= "Looks like Tres isn't going to come out."
    textbox_close_92
    actor_set_pose_114     0xF, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 1, 0
    say_93                 0xE, 0x185, 0x43    ;= "What a pain, puttin' off such a simple job. Hey Dos, you go drop off that Digimon, instead. Just throw it out if you want, it doesn't matter."
    textbox_close_92
    actor_set_pose_114     0xE, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x186, 0x44    ;= "Despite saying its a simple job, you don't want to do it, do you? Alright then, I'll go take a look while the pod is detaching."
    textbox_close_92
    actor_set_pose_114     0xF, 1, 7, 0
    actor_place_77         0xF, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     0xF, 0
    actor_place_at_75      0xF, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xF, 0
    wait_frames_11         0x3C
    actor_spawn_53         0x78, 0, 0xA, 0x199, 5, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xA, 0x16, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xC, 0, 0
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    actor_place_77         0xA, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x45    ;= "Whoa... What is that!? Could it be... an alien?! ... I... knew it! I knew all along that that thing was a spaceship!"
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x46    ;= "D-D-Didn't I say that from the start?! We gotta get out of here! Come on, ^P! You too, Agumon!"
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
    actor_place_at_75      0xC, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     9, 0
    actor_place_at_75      9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    actor_remove_83        0xC, 0
    actor_spawn_53         0x78, 0, 0xB, 0x187, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_place_77         0xB, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_at_75      0xF, 5, 0x50, 0x50, 0, 0
    wait_actor_idle_78     0xF, 0
    actor_place_77         0xF, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     0xF, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x187, 0x47    ;= "...Hey, are we really going to just leave it here?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 1, 0
    say_93                 0xE, 0x185, 0x48    ;= "Haven't we gone over this already? There's no point in whinin' over it now!"
    textbox_close_92
    actor_set_pose_114     0xE, 1, 1, 0
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x187, 0x49    ;= "Hmmm... Well, I guess it's fine..."
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x187, 0x4A    ;= "This place seems to be a fairly good location. Dark, humid... And it looks quite lively, too."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xE, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x4B    ;= "Let's get going."
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x199, 0x4C    ;= "Nume! Nume! I wanna go back with you! Don't leave me here, nume! You promised we'd always be together, nume!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x4D    ;= "Hey, ^P, I beg of you! That Digimon needs our help! So could you... ...become my Tamer?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         0xD, -1, 0x85, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x86, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x4E    ;= "Stop! You can't do this, Bandits!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    actor_emote_81         0xE, 0, 0
    actor_emote_81         0xF, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xE, 0
    actor_wait_emote_82    0xF, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     0xE, 1, 3, 0
    actor_set_pose_114     0xF, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 3, 0
    say_93                 0xF, 0x186, 0x4F    ;= "Has this Digimon been following us the whole time...?"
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
    say_93                 0xD, 0x196, 0x50    ;= "Why would you abandon your Digimon?! Aren't you guys friends?! If you leave a Digimon here, it'll cause a lot of trouble!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x51    ;= "Stay out of this! I don't take orders from brats! You got a problem with this? Well, come at me and see what happens!"
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x52    ;= "^P... Are you ready to go?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x53    ;= "So that one's got a Tamer now? No wonder it's suddenly so brave. Fine then. If you, by some miracle, manage to beat us, we'll leave here without a fuss."
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x54    ;= "...Hey, ^P. I don't have anyone in this world that I can call a friend. No one to rely on, nowhere to run, nowhere to hide. Despite that... are you willing to fight together with me?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
L2894:
    choice_110             1, 6, 1, 0x56, 0x57, 0x56, 0x55    ;= "Of course!" | "I won't fight..." | "Of course!" | "Will you become Agumon's Tamer, and fight by its side?"
    if_var_21              L28CC, 6, 0
    jump_2                 L2930
L28CC:
    if_var_21              L2928, 6, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x58    ;= "Come on, don't say that! You gotta fight together with me."
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
L2928:
    jump_1                 L2894
L2930:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 1    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x59    ;= "Don't worry ^P, with you by my side, everything will be fine! I chose you as my Tamer for a reason, after all!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_frame_79     8, 0x32, -1, 0
    actor_set_frame_79     0xD, 0x2C, -1, 0
    wait_frames_11         0x5A
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, -1, 0, -1, -1    ;= "-" | "-" | "Numemon" | "-" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0
    battle_option_102      8
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    image_show_68          1, 3, 9, 0
    image_show_68          1, 2, 0xA, 0
    spawn_slot_22          0, L3DA4
    spawn_slot_22          1, L3E44
    spawn_slot_22          2, L4054
    var_set_19             2, 3
    music_restore_98
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x48E
    party_heal_138
    wait_frames_11         0x28
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x5A    ;= "...We did it! I knew you'd make an amazing Tamer, ^P!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x5B    ;= "Unbelieveable... To think we'd be beaten by some kid."
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x187, 0x5C    ;= "...How lame."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 3, 0
    say_93                 0xF, 0x186, 0x5D    ;= "What a fine mess we've gotten ourselves into. This is why I hate the real world!"
    textbox_close_92
    actor_set_pose_114     0xF, 1, 3, 0
    actor_set_pose_114     0xF, 1, 1, 0
    actor_place_77         0xF, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     0xF, 0
    actor_place_77         0xF, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0xF, 0
    actor_place_at_75      0xF, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xF, 0
    actor_remove_83        0xF, 0
    wait_frames_11         0x28
    actor_place_at_75      9, 7, 0xE0, 0xB7, 0, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0x1E
    actor_place_77         9, -1, 0x6D, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x5E    ;= "Are you okay, ^P?! We came back to rescue you!"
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
    say_93                 9, 0x181, 0x5F    ;= "How do you like that, aliens?! Can't you see you're no match for our incredible strength!"
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x60    ;= "You promised you'd leave if we won, didn't you? Take Numemon with you and go back to the Digital World!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    actor_emote_81         0xE, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xE, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x61    ;= "Ugh, acting all tough just because you got lucky..."
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    actor_wait_anim_80     0xB, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x187, 0x62    ;= "You were the one speaking so highly of yourself earlier. Regardless of what you say, a loss is a loss. Don't go complaining about it after the fact."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_place_77         0xB, -1, 0x7C, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_at_75      0xB, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x63    ;= "...Hmph, whatever. Numemon! How long do you plan on standin' around!? We're leaving!"
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    actor_set_pose_114     0xE, 1, 7, 0
    actor_place_77         0xE, -1, 0x7E, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_at_75      0xE, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xE, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x64    ;= "So long as I'm here on this planet... There's no way I'll allow you aliens to have your way!"
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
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
    say_93                 9, 0x181, 0x65    ;= "Hmmm... So this is what a monster from space looks like? I didn't think it would look so... pathetic?!"
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xD, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xD, 0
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
    say_93                 0xC, 0x182, 0x66    ;= "I'm glad you're safe, ^P. You're not hurt, are you, Agumon? ...I'm sorry for running away and leaving you two behind."
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, 7, 0
    say_93                 0xF, 0x184, 0x67    ;= "Hey, ^P, Did you and Agumon manage to defeat that weird green monster?"
    textbox_close_92
    actor_set_pose_114     0xF, 1, 7, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x68    ;= "That creature's the same as me, a Digimon called Numemon. It's always been partners with those Bandits in the Digital World. So I wonder why they suddenly tried to abandon it...?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x69    ;= "Is this 'Digital World' the planet that you came from?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x6A    ;= "It's not a planet, but a whole different world."
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x6B    ;= "A different world...? Brother, what are you doing?"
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
    say_93                 0xF, 0x184, 0x6C    ;= "So this guy's the same creature as Agumon...?"
    textbox_close_92
    actor_set_pose_114     0xF, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 1, 0
    say_93                 0xB, 0x183, 0x6D    ;= "Is it dangerous to touch? It's still moving around..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0x6E    ;= "Don't worry. If anything happens, I'll protect you!"
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    sound_play_43          0x60    ;= "se328"
    sound_wait_44          0x60    ;= "se328"
    actor_emote_81         8, 0, 0
    actor_emote_81         0xD, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xD, 0
    actor_wait_emote_82    0xC, 0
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
    var_set_19             1, 1
    wait_frames_11         0x384
    spawn_slot_22          3, L4148
    spawn_slot_22          6, L42B0
    wait_frames_11         0x3C
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xF, 0
    spawn_slot_22          4, L4224
    wait_frames_11         0x3C
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 1, 0
    say_93                 0xC, 0x182, 0x6F    ;= "Yui! Takuto! Hiroyuki!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 1, 0
    actor_place_77         0xC, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_remove_83        0xC, 0
    spawn_slot_22          4, L4224
    wait_frames_11         0x28
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x70    ;= "Everyone's going to be taken to the Digital World! ^P, we've gotta get into the DigiShip! Hurry!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    actor_place_77         0xD, -1, 0x82, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x90, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_remove_83        0xD, 0
    spawn_slot_22          4, L4224
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x8F, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_remove_83        8, 0
    spawn_slot_22          4, L4224
    wait_frames_11         0x28
    var_set_19             3, 2
    var_set_19             6, 2
    wait_frames_11         0x60
    wait_frames_11         0x3C
    var_set_19             1, 5
    wait_frames_11         0x78
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          1, 3, -1, 0
    image_show_68          1, 2, -1, 0
    sound_play_43          0x277B    ;= "stop se339"
    slot_stop_26           0
    slot_stop_26           1
    slot_stop_26           2
    slot_stop_26           3
    slot_stop_26           4
    slot_stop_26           5
    slot_stop_26           6
    slot_stop_26           7
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
    ret_7
L3DA4:
    obj_create_59          0, 0x9DE, 0, 0x30, 0x9C, 0, 0, 0xC, 1, 0
L3DD0:
    parent_var_get_29      0, 0
    if_var_21              L3DF4, 0, 0
    wait_frames_11         0
L3DF4:
    if_var_21              L3E38, 0, 1
    obj_set_anim_60        1, 2
    sound_play_43          0x5F    ;= "se327"
    obj_wait_anim_61
    sound_wait_44          0x5F    ;= "se327"
    parent_var_set_28      0, 0
    wait_frames_11         0
L3E38:
    jump_1                 L3DD0
L3E40:
    exit_0
L3E44:
    obj_create_59          0, 0x9DA, 0, 0x80, 0x60, 3, 0, 0xA, 1, 0
L3E70:
    parent_var_get_29      1, 1
    if_var_21              L3E94, 1, 0
    wait_frames_11         0
L3E94:
    if_var_21              L3F30, 1, 1
    sound_play_43          0x62    ;= "se330"
    obj_set_anim_60        5, 1
    obj_wait_anim_61
    sound_play_43          0x63    ;= "se331"
    obj_set_anim_60        1, 0
    sound_wait_44          0x63    ;= "se331"
    sound_play_43          0x6B    ;= "se339"
    obj_move_63            0x90, 0x68, 0x333
    obj_wait_move_65
    obj_move_63            0x90, 0x58, 0x333
    obj_wait_move_65
    obj_move_63            0x60, 0x70, 0x333
    obj_wait_move_65
    parent_var_set_28      1, 2
    wait_frames_11         0
L3F30:
    if_var_21              L3F54, 1, 2
    wait_frames_11         0
    parent_var_set_28      1, 3
L3F54:
    if_var_21              L3FFC, 1, 3
    obj_move_63            0x50, 0x50, 0x333
    obj_wait_move_65
    sound_play_43          0x277B    ;= "stop se339"
    sound_play_43          0x68    ;= "se336"
    wait_frames_11         0x1E
    obj_set_anim_60        4, 1
    wait_frames_11         8
    obj_set_anim_60        2, 1
    wait_frames_11         0x14
    obj_set_anim_60        6, 1
    obj_wait_anim_61
    obj_set_anim_60        3, 0
    obj_move_63            0x50, 0x40, 0x333
    obj_wait_move_65
    parent_var_set_28      1, 4
    wait_frames_11         0
L3FFC:
    if_var_21              L4014, 1, 4
    wait_frames_11         0
L4014:
    if_var_21              L4048, 1, 5
    sound_play_43          0x6B    ;= "se339"
    obj_move_63            0x48, 0x20, 0x333
    obj_wait_move_65
    wait_frames_11         0
L4048:
    jump_1                 L3E70
L4050:
    exit_0
L4054:
    obj_create_59          0, 0x9DB, 0, 0x60, 0x38, 7, 0, 0x1E, 2, 0
L4080:
    parent_var_get_29      2, 2
    if_var_21              L40A4, 2, 0
    wait_frames_11         0
L40A4:
    if_var_21              L40F0, 2, 1
    obj_set_anim_60        1, 1
    sound_play_43          0x61    ;= "se329"
    obj_wait_anim_61
    parent_var_set_28      2, 2
    obj_set_anim_60        2, 1
    obj_wait_anim_61
    wait_frames_11         0
L40F0:
    if_var_21              L4108, 2, 2
    wait_frames_11         0
L4108:
    if_var_21              L413C, 2, 3
    obj_set_anim_60        2, 1
    obj_wait_anim_61
    parent_var_set_28      2, 2
    wait_frames_11         0
L413C:
    jump_1                 L4080
L4144:
    exit_0
L4148:
    wait_frames_11         3
    obj_create_59          0, 0x9D6, 0, 0x50, 0x70, 5, 0, 0x14, 2, 0
    obj_wait_anim_61
    obj_set_anim_60        1, 0
    var_set_19             0, 0
L4198:
    parent_var_get_29      3, 3
    parent_var_get_29      4, 4
    if_var_21              L41D8, 3, 0
    obj_set_anim_60        1, 0
    parent_var_set_28      3, 1
L41D8:
    if_var_21              L41E8, 3, 1
L41E8:
    if_var_21              L4210, 3, 2
    obj_set_anim_60        2, 1
    obj_wait_anim_61
    jump_2                 L4220
L4210:
    wait_frames_11         0
    jump_1                 L4198
L4220:
    exit_0
L4224:
    obj_create_59          0, 0x9D5, 0, 0x50, 0x70, 6, 0, 0xF, 1, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4264:
    var_set_19             0, 0x168
L4270:
    var_inc_15             0
    if_var_21              L429C, 0, 0x17C
    sound_play_43          0x5E    ;= "se326"
    var_set_19             0, 0
L429C:
    wait_frames_11         0
    jump_1                 L4270
L42AC:
    exit_0
L42B0:
    image_load_107         0x15
    blend_set_34           0, 2, 0x3D, 0x50, 0x28
L42D0:
    parent_var_get_29      6, 6
    if_var_21              L4640, 6, 0
    sound_play_43          0x64    ;= "se332"
    image_show_part_89     0, 1, 0x15, 8, 0xC, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0x10, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0x14, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0x18, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0x1C, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0, 0x10, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 4, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 8, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 0xC, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 0x10, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 0x14, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 0x18, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 0x1C, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 0, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 4, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 8, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    parent_var_set_28      6, 1
L4640:
    if_var_21              L47F0, 6, 1
    image_show_part_89     0, 1, 0x15, 8, 0xC, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    image_show_part_89     0, 1, 0x15, 8, 0x10, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    image_show_part_89     0, 1, 0x15, 8, 0x14, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    image_show_part_89     0, 1, 0x15, 8, 0x18, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    image_show_part_89     0, 1, 0x15, 8, 0x1C, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    image_show_part_89     0, 1, 0x15, 8, 0, 8, 4, 8, 8, 7
    wait_frames_11         0xC
    image_show_part_89     0, 1, 0x15, 8, 4, 8, 4, 8, 8, 7
    wait_frames_11         0xC
    image_show_part_89     0, 1, 0x15, 8, 8, 8, 4, 8, 8, 7
    wait_frames_11         0xC
L47F0:
    if_var_21              L4B8C, 6, 2
    sound_play_43          0x64    ;= "se332"
    image_show_part_89     0, 1, 0x15, 8, 8, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 4, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 0, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 0x1C, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 0x18, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 0x14, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    image_show_part_89     0, 1, 0x15, 8, 0x10, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 0xC, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 8, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 4, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 0, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    image_show_part_89     0, 1, 0x15, 8, 0x1C, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0x18, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0x14, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0x10, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, 0x15, 8, 0xC, 8, 4, 8, 8, 7
    wait_frames_11         2
    image_show_part_89     0, 1, -1, 0, 0, 0, 4, 8, 8, 7
    image_free_108         0x15
    blend_off_35           0
    jump_2                 L4B9C
L4B8C:
    wait_frames_11         0
    jump_1                 L42D0
L4B9C:
    exit_0
L4BA0:
    obj_create_59          0, 0x9DA, 0, 0x80, 0x60, 3, 0, 0xA, 2, 0
L4BCC:
    if_var_21              L4BE4, 1, 0
    wait_frames_11         0
L4BE4:
    jump_1                 L4BCC
L4BEC:
    exit_0
L4BF0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L4C08:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L4CA8, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L4C88, 0, 0
    digireport_175         1
    jump_5                 L4C90
L4C88:
    digireport_175         0
L4C90:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L4CA8:
    wait_frames_11         0
    jump_1                 L4C08
L4CB8:
    set_handler_55         L4CC4
    exit_0
L4CC4:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L4D08, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L4D18
L4D08:
    control_on_57
    set_handler_55         0
    ret_7
L4D18:
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    spawn_slot_22          0, L7D0C
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L4E40
    if_flag_47             L4E18, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L4E18:
    if_flag_47             L4E40, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L4E40:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L4E5C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L4E90:
    set_handler_55         L4E9C
    exit_0
L4E9C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L542C, 0x65, 1    ;= "battle lost"
    image_show_68          1, 0, 0x10, 0
    party_actors_remove_126
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    actor_set_frame_79     0, 0x35, -1, 0
    actor_shadow_134       0, 0, 0
    screen_fade_86         0, 1, 0x10
    fade_on_player_109
    wait_frames_11         0x1E
    sound_play_43          0x8A    ;= "se370"
    sound_wait_44          0x8A    ;= "se370"
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          0, 0, -1, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    image_show_68          1, 0, -1, 0
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L5364, 0x577, 1
    if_flag_47             L5364, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L5364:
    if_flag_47             L5404, 0x453, 0    ;= "story finished"
    if_flag_47             L539C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L539C:
    if_flag_47             L53C4, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L53C4:
    if_flag_47             L53EC, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L53EC:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L5404:
    if_flag_47             L542C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L542C:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L5450:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L553C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L553C:
    if_var_21              L5578, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5578:
    if_var_21              L5670, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L6694
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L619C
L5670:
    set_handler_55         0
    ret_7
L567C:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L5768, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5768:
    if_var_21              L5938, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1F2, 0x28, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x170, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L66D4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5908, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L58E0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L58E0:
    if_flag_47             L5908, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5908:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L619C
L5938:
    set_handler_55         0
    ret_7
L5944:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L5A30, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5A30:
    if_var_21              L5C00, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x140, 0x10, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x92, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L6714
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5BD0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5BA8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5BA8:
    if_flag_47             L5BD0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5BD0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L619C
L5C00:
    set_handler_55         0
    ret_7
L5C0C:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L5CF8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5CF8:
    if_var_21              L5EC8, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1E6, 0x18, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x150, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L6754
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5E98, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5E70, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5E70:
    if_flag_47             L5E98, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5E98:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L619C
L5EC8:
    set_handler_55         0
    ret_7
L5ED4:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L5FC0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5FC0:
    if_var_21              L6190, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1C0, 0x30, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x150, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L6754
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L6160, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6138, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6138:
    if_flag_47             L6160, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6160:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L619C
L6190:
    set_handler_55         0
    ret_7
L619C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L61D4, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L61D4:
    if_var_21              L61FC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L61FC:
    field_screen_153       0, 0
    if_var_21              L6248, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L6248:
    if_var_21              L62A8, 1, 0
    if_flag_47             L6280, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6280:
    if_flag_47             L62A8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L62A8:
    if_var_21              L62D0, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L62D0:
    if_var_21              L62F8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L62F8:
    if_var_21              L6320, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L6320:
    if_var_21              L6348, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L6348:
    if_var_21              L6370, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L6370:
    if_var_21              L6398, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L6398:
    if_var_21              L63C0, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L63C0:
    if_var_21              L63E8, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L63E8:
    if_var_21              L6410, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L6410:
    if_var_21              L6438, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L6438:
    if_var_21              L6460, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L6460:
    if_var_21              L6488, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L6488:
    if_var_21              L64B0, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L64B0:
    if_var_21              L64D8, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L64D8:
    if_var_21              L6500, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L6500:
    if_var_21              L6528, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L6528:
    if_var_21              L6550, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L6550:
    if_var_21              L6578, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L6578:
    if_var_21              L65A0, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L65A0:
    if_var_21              L65C8, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L65C8:
    if_var_21              L65F0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L65F0:
    if_var_21              L6618, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L6618:
    if_var_21              L6640, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L6640:
    if_var_21              L6668, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L6668:
    if_var_21              L6690, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L6690:
    ret_7
L6694:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L66D4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6714:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6754:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6794:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L686C:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L6944:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L6A1C:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L6AF4:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -32, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L6BCC:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x20, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L6CA4:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -64, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L6D7C:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x40, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L6E54:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L6F2C:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L7004:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L70DC:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L71B4:
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2C, -1, 0
    actor_wait_anim_80     0, 0
    actor_shadow_134       0, 0, 0
    sound_play_43          0x1C    ;= "se105: jump (inferred)"
    actor_move_rel_76      0, -1, 8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_set_frame_79     0, 0x2F, 1, 0
    actor_wait_anim_80     0, 0
    actor_move_rel_76      0, -1, 0x10, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L7348:
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2D, -1, 0
    actor_wait_anim_80     0, 0
    actor_shadow_134       0, 0, 0
    sound_play_43          0x1C    ;= "se105: jump (inferred)"
    actor_move_rel_76      0, -1, -8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, -8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_set_frame_79     0, 0x30, 1, 0
    actor_wait_anim_80     0, 0
    actor_move_rel_76      0, -1, -16, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L74DC:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L75D8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L75D8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7614:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L7710
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L7710:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L774C:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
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
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L79B4:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L79F0:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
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
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L7C58:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L7C94:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L7CD0:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L7D0C:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7D5C:
    exit_0
.data
.points  ; id, x, y
    .point 144, 32, 136
    .point 142, 56, 140
    .point 143, 40, 132
    .point 141, 72, 148
    .point 126, 32, 104
    .point 125, 40, 100
    .point 124, 48, 96
    .point 123, 56, 92
    .point 122, 64, 88
    .point 121, 72, 84
    .point 120, 80, 80
    .point 135, 48, 112
    .point 128, 64, 104
    .point 127, 64, 120
    .point 137, 72, 116
    .point 119, 80, 112
    .point 131, 88, 140
    .point 132, 96, 136
    .point 113, 104, 131
    .point 114, 112, 128
    .point 115, 120, 124
    .point 103, 136, 148
    .point 104, 144, 143
    .point 105, 152, 139
    .point 101, 216, 188
    .point 100, 224, 183
    .point 139, 112, 112
    .point 138, 88, 108
    .point 136, 72, 108
    .point 133, 80, 128
    .point 140, 112, 144
    .point 134, 96, 120
    .point 130, 64, 152
    .point 129, 96, 104
    .point 106, 160, 135
    .point 109, 128, 135
    .point 108, 176, 127
    .point 107, 192, 119
    .point 102, 232, 179
    .point 110, 144, 127
    .point 117, 144, 111
    .point 111, 160, 119
    .point 116, 128, 119
    .point 112, 176, 111
    .point 118, 160, 103
.areas  ; id, then the x, y of 4 corners, clockwise
