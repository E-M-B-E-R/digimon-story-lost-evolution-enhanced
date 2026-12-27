# Event flags

The game remembers its story in 5000 flags, numbered 0 to 4999. Each is on or off, and all of them are in the save file
([save_data](save_data.md)). The [list of flags](flag_list.md) shows every flag the game uses.

```
python3 tools/flags.py 1210          # name and every use of a flag
python3 tools/flags.py find Agumon   # flags with this word in their name
python3 tools/flags.py free 50       # unused ranges of at least 50 flags
make flags                           # write the list again
```

## Who uses flags

| Where | |
|---|---|
| scripts | `flag_set_45`, `flag_clear_46`, `if_flag_47`, `if_flags_all_48`, `if_flags_any_49`, `wait_flag_192` ([commands](script_commands.md)). `make comments` writes the names behind them |
| wild Digimon | up to four conditions per row and two per map in `data/encounters.txt` |
| Key Items | owning one is a flag, `event_flag` in `data/item_effects.txt` |
| quests | accepted, started, steps, finished |
| code | `event_flag_set` `0x020AD05C`, `event_flag_clear` `0x020AD09C`, `event_flag_test` `0x020AD0DC`; the number is in r0 |

`if_flag_47 L0100, 1210, 1` goes on with the next line when flag 1210 is set and jumps to `L0100` when it is not.

## Ranges

| Flags | |
|---|---|
| 100 to 205 | used by the code: battle result, menus, resuming a save. 100 to 148 are cleared in the saved copy |
| 300 to 325 | area 0 to 25 is open; 330 to 355: it is marked as new |
| 360 to 362 | worlds that are open |
| 1000 to 1031 | cleared every time the player enters a map |
| 1102 to 1107 | part of the story. Each part clears the flag of the part before |
| 1121 to 1125 | Tamer Rank |
| 1160 to 1499 | scenes that have been shown |
| 1502 to 1999 | quests, mostly 10 numbers per quest. 1991 is not a quest: it blocks events |
| 2001 to 2119 | chests |
| 2330 to 2366, 2452 to 2524 | obstacles, boss scenes and doors, among others |
| 2540 to 2700 | Key Items |
| 2701 to 2996 | rewards and scenes of single characters, among others |
| 299, 1991, 4999 | while one is set, map events, talking and the menu do not work |

The middle of the table is a summary of where the scripts set the flags, not something the code knows about.

## Free flags

No script, quest, encounter row, item or known code uses **2997 to 4979**. The tool cannot see a number that code
calculates in an unusual way. Not tried out in a running game.

* 4980 to 4982, 4990 and 4991 belong to the encounter items of this hack (`src/enhanced/encounter_items.s`).
* The smaller gaps between the ranges are also unused, but some lie between flags of one quest or one scene.
* A flag that your own code uses needs a line in `symbols/flags.txt`, so that the tool counts it as used.
* An old save keeps the flags it has. A new flag is off in it.

## Names

Names of areas, quests, Key Items, chests and doors come from the data and follow your edits. A chest or a door is recognised by a piece of
script that sets one flag and gives an item or asks for a key. All other names are lines in `symbols/flags.txt`, and "inferred"
marks a guess. For flags without a name, the list shows where they are set and what is said next.

Scripts 0002 to 0005 are test menus of the developers. They set hundreds of flags to jump to a point of the story.
