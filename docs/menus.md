# Menu screens

The menus opened in the field and in the DigiLab share one system. A screen is a number from 0 to 111, and each number covers one of the two
displays. An odd number and the even number before it are shown together.

| Table (ARM9) | One entry per screen |
|---|---|
| `0x0215A38C` | start: loads pictures, creates sprites, writes the text |
| `0x0215A54C` | event: the other display chose something, for example another row of a list |
| `0x0215A70C` | two entries: update (every frame, reads the buttons and the touch screen) and end |

An entry that points to `0x020BB54C` does nothing. The functions are named after the screen: `menu_key_items_start`,
`menu_key_items_update`, `menu_key_items_end`.

| Screens | Functions | Shows |
|---|---|---|
| 0, 2, 4, 70, 74, 78, 82, 88, 92, 108 | `menu_party_stats` | stats of the chosen Digimon |
| 1, 3, 61, 71 | `menu_party` | the party, change the order |
| 5, 13 | `menu_digimon_entries` | strength, skills, equipment, traits, Digivolution |
| 6, 72, 76, 80, 84, 90, 94, 110 | `menu_digimon_strength` | level and stats |
| 7, 73, 77, 81, 85, 91, 95, 111 | `menu_digimon_profile` | aptitude, friendship, target, weakness, personality |
| 8, 10, 56 | `menu_skill_info` | the chosen skill |
| 9, 11 | `menu_skill_list` | the skills of a Digimon, change the order |
| 12 | `menu_equipment_current` | what is worn now |
| 14, 16 | `menu_equipment_compare` | stats before and after a change |
| 15, 17 | `menu_equipment_list` | choose a weapon or armor |
| 18 | `menu_trait_info` | the chosen trait |
| 19 | `menu_trait_list` | traits and support skill |
| 20 | `menu_main_status` | party and Bits next to the main menu |
| 21 | `menu_main` | the main menu |
| 22 | `menu_item_categories_top` | picture next to the categories |
| 23 | `menu_item_categories` | consumables, weapons, ..., key items |
| 24, 60 | `menu_item_info` | the chosen item |
| 25 | `menu_item_list` | use an item |
| 26, 28 | `menu_equipment_info` | the chosen weapon or armor |
| 27, 29 | `menu_equipment_bag` | weapons or armor in the bag |
| 30 | `menu_farm_goods_info` | the chosen Farm Goods |
| 31 | `menu_farm_goods_list` | Farm Goods in the bag |
| 32, 34, 68 | `menu_plate_info` | the chosen Bug Plate or DigiPlate |
| 33, 35 | `menu_plate_list` | the plates |
| 36 | `menu_key_item_info` | the chosen Key Item |
| 37 | `menu_key_items` | the Key Items |
| 38, 40 | `menu_quest_info` | the current quest |
| 39 | `menu_quest_status` | quests completed, Tamer Points |
| 41 | `menu_quest_details` | conditions and progress of a quest |
| 42 | `menu_farm_island` | a Farm Island |
| 43 | `menu_farm_menu` | Digimon, goods and boards on the island |
| 44, 46 | `menu_tamer_profile` | name, gender, rank |
| 45 | `menu_tamer_menu` | Tamer info and the galleries |
| 47 | `menu_tamer_records` | Digimon collected, times saved, ... |
| 48, 50, 102, 104 | `menu_egg_gallery_info` | the chosen DigiEgg |
| 49, 103 | `menu_egg_gallery` | DigiEgg gallery |
| 52 | `menu_dex_info` | Digimon met and befriended |
| 53 | `menu_dex_list` | Digimon gallery |
| 54 | `menu_save_info` | place and play time |
| 55 | `menu_save_confirm` | "Would you like to save?" |

The numbers were matched by running each start function and looking at the text it asks for. Not identified yet:
51, 105, 57, 58, 59, 69, 63, 65, 67, 75, 89, 109, 79, 83, 93, 86, 87, 96, 98, 100, 97, 99, 101, 106. Their functions are called `menu_screen_<number>_...`. Shops are not in this list; their code is in overlay 0.

## Data of a running screen

`ui_screen_open` (`0x020BB58C`) starts a task for each display. The task is the first argument of every function above.

| Task | |
|---|---|
| +0x20 | display |
| +0x34 | screen number |
| +0x8C | pointer to the work area |

| Work area | |
|---|---|
| +0x28 | up to 48 sprites, made by `ui_create_objects` from a list of 16-byte entries |
| +0x18C | message packs that are loaded |
| +0x1D8 | the screen to go to next; `ui_fade_out` usually comes just before it is set |
| +0x1E8, +0x1EA | cursor (column, row) in most lists |

Text comes from page 13 of `text/MESPAK01.tsv`: `ui_msg_slot_load`, then `ui_msg_slot_get_string` with the line number.
Text and numbers are drawn into canvases with `canvas_draw_text` and `canvas_draw_number`, and `canvas_upload` shows them.

## Saving

| Function | |
|---|---|
| `save_write_task` `0x020F9458` | the whole save, step by step |
| `save_data_store` `0x020ACE5C` | copies the game's data into the buffer with time, number of saves and checksum. Mode 2 makes a new game |
| `save_checksum_calc` `0x020AD328` | exclusive or of all 32-bit words of 0x7FE0 bytes; stored at +0x4078, which is -1 while it is calculated |
| `save_load_task` `0x020F9794` | loading |
| `save_data_restore` `0x020ACF84` | copies the buffer back into the game |
| `backup_...` `0x0209BCA8` to `0x0209C974` | reading and writing the save chip (EEPROM or flash) in small steps |

What is in it: [save_data](save_data.md).
