# Script commands

Every command an event script in `data/scripts/` can use. How scripts are built and edited is in
[script_vm](script_vm.md).

Only the number at the end of a command counts when a script is built, so scripts with older names still work.
`make comments` changes them to the names used here.

The descriptions come from the code of the game and from the scripts that use the commands. "Probably" marks a
guess. `a`, `b` and `c` are operands whose meaning is not known.

- **label**: a place in the same script. Commands that start with `if_` go on with the next line when the test is true,
  and jump to the label when it is not.
- **var**: number of a variable, 0 to 7. To use the *value* of a variable as an operand, write `v0` to `v7`.
- **actor**: 0 is the player, 1 to 3 are the partners, 8 and up are the characters of the script.
- **screen**: 0 is the screen with the map, 1 the other one.
- **slot**: a script can run up to 8 other script tasks at once, in slots 0 to 7.

## Tests of `if_var_21`

The second operand is the number of the variable plus one of these. `if_var_21 L0100, 0x5002, 3` goes on when variable 2 is
not 3.

| Added | Goes on when the variable is |
|---|---|
| 0 | equal to the value |
| 0x1000 | less |
| 0x2000 | greater |
| 0x3000 | less or equal |
| 0x4000 | greater or equal |
| 0x5000 | not equal |

## Numbers of `var_get_info_133`

| Info | Puts into the variable |
|---|---|
| 0 | how many you have of item `id` |
| 1 | 1 if you have item `id` and it is not new, otherwise 0 |
| 2 | 1 if item `id` is new |
| 3 | Tamer Points |
| 4 | Bits |
| 5 | number of finished quests |
| 6 | a number stored for each DigiPlate, `id` = its item (0x21B to 0x317) |
| 7 | species of the chosen Digimon |
| 8 | its level |
| 9 | how many Digivolutions it can do now |
| 10 | its stage |
| 11 | its field skill |
| 12 | what kind of item lies on its farm island, 0 = none |

## Options of `battle_option_102`

Each line turns on one option, so a battle can have several lines.

| Option | Effect |
|---|---|
| 0x02 | no Move command |
| 0x04 | no Item command |
| 0x08 | no Guard command |
| 0x10 | no Escape command |
| 0x20 | no Change command. The game does this itself when nobody is in reserve |
| 0x40 | the scan rate does not rise |

The scripts only use 0x08 (once), 0x10 and 0x40. The names of the commands come from the order of their texts.

## All commands

<!-- commands: written by tools/script_ops.py -->
| Command | Operands | What it does |
|---|---|---|
| `exit_0` |  | Ends this script task. |
| `jump_1` | label | Goes to the label. |
| `jump_2` | label | Same as 1. |
| `jump_3` | label | Same as 1. |
| `jump_if_var_4` | label, value, var | Jumps when the variable has this value. `var` is a plain number here. |
| `jump_5` | label | Same as 1. |
| `call_6` | label | Runs the code at the label until its `ret`, up to 8 deep. |
| `ret_7` |  | Goes back to after the `call`. |
| `spawn_8` | label | Starts another script task at the label. |
| `script_load_9` | script, value | Loads another script file into this task. |
| `goto_10` | label | Same as 1. |
| `wait_frames_11` | frames | Waits. 60 frames are one second. |
| `var_random_12` | var, limit | Sets the variable to a random number from 0 to `limit` - 1. |
| `if_pad_13` | label, buttons | Goes on when the buttons are pressed, otherwise jumps. The high digits of `buttons` choose the kind of press. |
| `wait_button_14` | frames, buttons | Waits until one of the buttons is pressed or the time is over. -1 frames = no time limit. |
| `var_inc_15` | var | Adds 1 to the variable. |
| `var_dec_16` | var | Takes 1 from the variable. |
| `var_add_17` | var, value | Adds the value to the variable. |
| `var_sub_18` | var, value | Takes the value from the variable. |
| `var_set_19` | var, value | Sets the variable. |
| `wait_var_20` | var, value | Waits until the variable has this value (another task has to set it). |
| `if_var_21` | label, test + var, value | Goes on when the test is true, otherwise jumps to the label. See the tests below. |
| `spawn_slot_22` | slot, label | Starts a script task at the label and remembers it in slot 0 to 7. |
| `spawn_file_slot_23` | slot, script, value | Like 22, with another script file, which starts at its first command. |
| `slot_pause_24` | slot | Pauses the task in the slot and the tasks it started. |
| `slot_resume_25` | slot | Lets it continue. |
| `slot_stop_26` | slot | Stops the task in the slot. -1 = all slots. |
| `slot_wait_27` | slot | Waits until the task in the slot has ended. -1 = all slots. |
| `parent_var_set_28` | var, value | Sets a variable of the task that started this one. |
| `parent_var_get_29` | parent var, var | Copies a variable of the task that started this one. |
| `nop_30` |  | Does nothing. |
| `nop_31` |  | Does nothing. |
| `mode_change_32` | mode | Changes the screen mode of the engine. |
| `if_not_reset_33` | label | Goes on when the reset value of the console is 0, otherwise jumps. |
| `blend_set_34` | screen, top layers, bottom layers, top %, bottom % | Mixes screen layers (see-through pictures). The layers are bits. |
| `blend_off_35` | screen | Ends 34. |
| `var_hour_36` | var | Probably reads the hour of the clock. No script uses it. |
| `nop_37` | value | Reads its operand and does nothing. |
| `soft_reset_on_38` |  | Allows the reset with L + R + Start + Select. |
| `soft_reset_off_39` |  | Forbids it. |
| `nop_40` | value | Reads its operand and does nothing. |
| `music_play_41` | music | Plays music. -1 stops it, -2 plays the music of the map. |
| `music_wait_42` |  | Waits until no music plays. |
| `sound_play_43` | sound | Plays a sound. Sound + 10000 stops it. |
| `sound_wait_44` | sound | Waits until the sound is over. |
| `flag_set_45` | flag | Sets an event flag. |
| `flag_clear_46` | flag | Clears an event flag. |
| `if_flag_47` | label, flag, value | Goes on when the flag has the value (1 = set, 0 = clear), otherwise jumps. |
| `if_flags_all_48` | label, n, n x (flag, value) | Goes on when all pairs are true, otherwise jumps. |
| `if_flags_any_49` | label, n, n x (flag, value) | Goes on when at least one pair is true, otherwise jumps. |
| `map_load_50` | screen, map row, width, height | Loads a map of `data/maps.txt`. See [maps](maps.md). |
| `map_unload_51` | screen | Removes the map with its actors and the object of this task. Used before `warp`. |
| `area_trigger_52` | area, label, trigger, value | Runs the code when the player is in the area. See [maps](maps.md). |
| `actor_spawn_53` | point, label, actor, sprite, direction, flags, a, b, screen, dx, dy | Creates an actor at a point of the script, moved by dx, dy. The label runs when the player talks to it. Sprite 0x2E6 = the chosen Digimon. |
| `player_place_54` | direction, point, 0 | Creates the player and the partners. A `warp` replaces the point by its own. |
| `set_handler_55` | label | Chooses the code that runs as the next event. 0 = none. |
| `run_handler_56` |  | Runs that event. |
| `control_on_57` |  | End of an event: the player can move again and the camera follows the player. |
| `control_off_58` |  | Start of an event: the player cannot move. |
| `obj_create_59` | screen, picture, animation, x, y, palette, a, b, c, flags | Creates the picture object of this task. A task has one object. |
| `obj_set_anim_60` | animation, mode | Changes the animation of the object. |
| `obj_wait_anim_61` |  | Waits until its animation is over. |
| `obj_set_position_62` | x, y | Puts the object somewhere. |
| `obj_move_63` | x, y, speed | Moves the object to x, y. Speed 0x1000 = 1 pixel per frame. |
| `obj_move_curve_64` | frames, x1, y1, x2, y2 | Moves the object along a curve that is drawn towards x1, y1 and ends at x2, y2, counted from where it is. |
| `obj_wait_move_65` |  | Waits until 63 is over. |
| `obj_flags_set_66` | flags | Sets flags of the object (2 = hidden). |
| `obj_flags_clear_67` | flags | Clears them. |
| `image_show_68` | screen, layer, image, palette | Shows a full-screen picture on a layer. Image -1 clears the layer. |
| `menu_script_69` | label | Sets the code that opens the menu. |
| `warp_70` | script, point, 0 | Leaves for another script. See [maps](maps.md). |
| `camera_follow_71` | actor, screen | The camera follows this actor. |
| `camera_set_72` | x, y, speed, screen | Moves the camera to a position of the map. |
| `wait_camera_73` | screen | Waits until the camera has arrived. |
| `camera_look_at_74` | actor, dx, dy, speed, screen | Moves the camera to an actor. |
| `actor_place_at_75` | actor, direction, x, y, speed, screen | Moves an actor to a position. Speed 0 = at once. |
| `actor_move_rel_76` | actor, direction, dx, dy, speed, screen | Moves an actor by a distance. Direction -1 = the way it walks. |
| `actor_place_77` | actor, direction, point, speed, screen | Moves an actor to a point of the script. |
| `wait_actor_idle_78` | actor, screen | Waits until the actor has arrived. |
| `actor_set_frame_79` | actor, animation, mode, screen | Plays an animation of the actor. -1 = back to normal. |
| `actor_wait_anim_80` | actor, screen | Waits until that animation is over. |
| `actor_emote_81` | actor, emote, screen | Shows a bubble above the actor (0 to 6). |
| `actor_wait_emote_82` | actor, screen | Waits until the bubble is gone. |
| `actor_remove_83` | actor, screen | Removes an actor. |
| `player_remove_84` |  | Removes the player and the partners. |
| `palette_rotate_85` | screen, palette, first colour, colours, steps | Turns the colours of a palette in a circle. |
| `screen_fade_86` | kind, screen, frames | Fades. 0 = the picture appears, 1 = it turns black, 2 and 3 = the same, probably with white. Screen 3 = both. |
| `wait_fade_87` | screen | Waits until the fade is over. |
| `layers_show_88` | screen, layers | Shows only these layers, as bits (0x1F = all). Screen 3 = both. |
| `image_show_part_89` | screen, layer, image, palette, x, y, w, h, to x, to y | Shows a part of a picture. All sizes are in tiles of 8 pixels. |
| `textbox_open_90` | screen, place, style, x, y | Opens the text box. x and y only when `style` is odd. |
| `textbox_clear_91` | value | Empties the text box and leaves it open. |
| `textbox_close_92` |  | Closes it. |
| `say_93` | actor, portrait, message | Shows a message of `text/MESPAK03.tsv` with the name of the actor. |
| `textbox_hide_94` |  | Removes the box at once. |
| `music_volume_95` | volume | 0 to 127. -1 = full. |
| `encounter_start_96` |  | Starts the battle. See [enemies](enemies.md). |
| `music_save_97` |  | Remembers the music that plays. |
| `music_restore_98` |  | Plays the remembered music again. |
| `stage_trigger_99` | area, label | Turns on wild battles. See [encounters](encounters.md). |
| `obj_remove_100` |  | Removes the object of this task. |
| `battle_enemies_101` | enemy x 5 | Enemies of the next battle, one for each place. -1 = empty. |
| `battle_option_102` | option | Turns on one option of the next battle. See below. |
| `battle_music_103` | music | Music of the next battle. |
| `battle_background_104` | background | Background of the next battle. |
| `battle_init_105` |  | Prepares a battle with the values of the map. Comes before 101 to 104. |
| `actor_face_actor_106` | actor, target, pose, screen | Turns an actor towards another one. |
| `image_load_107` | image | Loads a picture before it is shown. |
| `image_free_108` | image | Forgets it. |
| `fade_on_player_109` |  | The picture fades out around the player. |
| `choice_110` | first answer, var, options, 4 or 6 messages | Asks a question: the answers, then the question as the last message. The number of the answer goes to the variable. The cursor starts on `first answer`. |
| `if_touch_area_111` | label, area | Goes on when the pen touches an area of the map, otherwise jumps. |
| `if_touch_box_112` | label, x1, y1, x2, y2 | The same for a part of the screen. |
| `if_touch_obj_113` | label | The same for the object of this task. |
| `actor_set_pose_114` | actor, pose, direction, screen | Changes pose and direction. -1 = as before. |
| `if_facing_115` | label, actor, directions, screen | Goes on when the actor looks in one of the directions (bits 0 to 7), otherwise jumps. |
| `area_map_116` | var, world | Opens the map where you choose an area. The answer goes to the variable. |
| `world_unlock_117` | world | Opens a world (0 to 2) for 119. |
| `area_unlock_118` | area | Opens an area (0 to 25) for 116 and marks it as new. |
| `world_menu_119` | var | Opens the list of worlds. The answer goes to the variable, -1 = none. |
| `shop_open_120` | shop | Opens a shop. See [items](items.md). |
| `give_item_121` | item, count | Gives an item. |
| `give_bits_122` | bits | Gives Bits. A negative number takes them. |
| `give_tamer_points_123` | points | Gives Tamer Points. |
| `textbox_shake_124` | strength, kind | Shakes the text box (1 to 64). |
| `party_actors_place_125` |  | Creates the partners behind the player. |
| `party_actors_remove_126` |  | Removes the partners. |
| `actor_move_to_actor_127` | actor, direction, target, speed, screen | Moves an actor to where another one is. |
| `obj_create_at_point_128` | screen, picture, animation, point, palette, a, b, c, flags | Like 59, at a point of the script. |
| `party_trail_reset_129` |  | Forgets the path on which the partners follow the player. |
| `image_move_130` | screen, layer, x, y, speed | Moves a picture to x, y, in pixels. |
| `image_set_position_131` | screen, layer, x, y | The same at once. |
| `actor_change_sprite_132` | screen, actor, sprite, direction, flags, a, b | Replaces an actor by another sprite at the same place. -1 = the player. |
| `var_get_info_133` | info, var, id | Puts a number about the game into a variable. See below. |
| `actor_shadow_134` | screen, actor, on | Shows (1) or hides (0) the shadow of an actor, for ladders and jumps. |
| `script_enter_135` | script | Loads a script and counts as being there. No script uses it. |
| `party_find_field_skill_136` | skill, var | Finds a Digimon in the party with this field skill: 1 Bulldoze, 2 Tree Cut, 3 Ice Melt, 4 Dig, 5 Dive. The variable gets its species, or -1. |
| `if_plates_below_137` | label, needed, slot, slot | Goes on when fewer Leftover Plates were handed in, and writes that number and the number missing into two name slots. Otherwise jumps. |
| `party_heal_138` |  | Fills HP and MP of the whole party. |
| `plates_hand_in_139` |  | Takes all Leftover Plates and adds them to the number handed in. |
| `quest_counter_140` |  | Opens the quest screen. |
| `if_item_141` | label, item, count | Goes on when you have this many of the item, otherwise jumps. |
| `scan_rate_set_142` | species, percent | Sets the scan rate. |
| `give_digimon_143` | species, level | Creates a Digimon and makes it the chosen one. 144, 145, 148, 156 and 157 work on it. |
| `digimon_rename_144` | slot | Asks for its nickname and writes that into a name slot. |
| `party_add_145` |  | Puts it into the party: in front if fewer than 3 are there, otherwise behind. |
| `menu_open_146` |  | Opens the menu. |
| `party_clear_147` |  | Empties the party. |
| `party_set_148` | place | Puts it at this place of the party. |
| `title_screen_149` | var | Shows the title screen. The answer goes to the variable. |
| `sound_volume_150` | volume | Volume of everything but the music. -1 = full. |
| `lab_open_151` | value | Opens the DigiLab. |
| `farm_open_152` | value | Opens the DigiFarm. |
| `field_screen_153` | action, value | The field display on the second screen: 0 = shows it, 3 = removes it. |
| `farm_create_154` | kind | Creates a farm island. |
| `farm_rename_155` | slot | Asks for its name. |
| `farm_add_digimon_156` |  | Puts the chosen Digimon on that island. |
| `digimon_set_level_157` | level | Sets its level (1 to 100). |
| `resume_done_158` |  | Clears flag 0x75, which is set while a saved game continues. |
| `digimon_say_159` | mode, pose, message, flags | A line of the chosen Digimon. Mode 1 = `text/MESPAK05.tsv`, with other words for each personality. |
| `field_screen_panel_160` | on | Shows (1) or hides (0) the panel of the second screen, and waits. |
| `field_screen_actors_161` | on | Brings back (1) or removes (0) the Digimon on the second screen. |
| `nop_162` | value | Reads its operand and does nothing. |
| `nop_163` |  | Does nothing. |
| `nop_164` |  | Does nothing. |
| `nop_165` |  | Does nothing. |
| `nop_166` |  | Does nothing. |
| `camera_look_at_point_167` | screen, point, dx, dy, speed | Moves the camera to a point of the script. |
| `nop_168` |  | Does nothing. |
| `if_no_digimon_mark_169` | label | Goes on when the chosen Digimon has no mark, otherwise jumps. No script uses it. |
| `digimon_mark_170` |  | Sets that mark. No script uses it. |
| `if_quest_171` | label, state | Goes on when the active quest is in this state: 0 = not accepted yet, 1 = accepted, 2 = all steps done. Otherwise jumps. |
| `quest_say_reward_172` | line | Shows one line of the reward: 0 to 2 items, 3 and 4 numbers. |
| `quest_finish_173` |  | Gives the reward and closes the active quest. |
| `quest_accept_174` |  | Accepts it. |
| `digireport_175` | open | Opens the DigiReport (1), or takes over its results without showing it (0). |
| `place_name_show_176` |  | Shows the name of the place. |
| `actor_show_177` | screen, actor, on | Shows (1) or hides (0) an actor. Its shadow is separate, see 134. |
| `actor_flash_178` | screen, actor, colour, a, b | Colours an actor for a moment. The colour is a DS colour, 0x7FFF = white. |
| `actor_wait_flash_179` | screen, actor | Waits until 178 is over. |
| `nop_180` |  | Does nothing. |
| `password_screen_181` | var | Asks for a Secret Password. The variable gets its number + 1, or 0 for a wrong one. |
| `player_get_position_182` | var x, var y | Writes the position of the player into two variables. |
| `logo_screens_183` |  | Shows the logos at the start of the game. |
| `nop_184` |  | Does nothing. |
| `wireless_open_185` |  | Opens the wireless menu. |
| `item_effect_show_186` | actor, item | Shows the effect of an item on an actor and plays its sound. No script uses it. |
| `number_show_187` | actor, number, label | Shows a number above an actor. The label runs once for each digit. |
| `if_item_kind_188` | label, kind, item | Tests what an item does; only kind 0 can be true. No script uses it. |
| `save_game_189` | value | Opens the save screen. |
| `nop_190` |  | Does nothing. |
| `slot_give_obj_191` | slot | Gives the object of this task to the task in the slot as well. |
| `wait_flag_192` | flag, value | Waits until the flag has the value. |
| `palette_anim_193` | slot, screen, flags, first colour, colours, step, speed, count | Keeps turning the colours of a palette, for flowing water and lights. Slot 0 to 2. |
| `palette_anim_stop_194` | slot | Stops 193. |
| `palette_anim_wait_195` | slot | Waits until 193 is over. |
| `layers_order_196` | screen, layer 0, 1, 2, 3 | Sets which layer is in front. 0 = front. |
| `actor_get_position_197` | actor, screen, var x, var y | Writes the position of an actor into two variables. |
| `wfc_check_198` |  | Checks at the start of a game if the Nintendo WFC settings belong to this console. |
<!-- end of commands -->
