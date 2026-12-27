# Memory map

Addresses of the running game, for debuggers, cheats and your own code. They hold for an unedited ROM. Your code cannot move what is
already in memory, so they stay the same in a hack.

## Regions

| From | To | |
|---|---|---|
| `0x01FF8000` | `0x01FF8540` | fast code memory (ITCM), copied there when the game starts |
| `0x02000000` | `0x0215C100` | main program and its data |
| `0x0215C100` | `0x0223BC00` | variables of the main program; 0 when the game starts |
| `0x0223BC00` | | overlay 0, 1 or 2 with its variables |
| `0x02264100` | | overlay 3, 4 or 5 with its variables |
| `0x02278380` | | extra code of a hack ([hooks](hooks.md)), then the heap |
| | `0x023E0000` | end of the heap |
| `0x027E0000` | | fast data memory (DTCM): stack and interrupt data |

Overlays that share an address are never in memory together. An address in such a place only means something while the right one is loaded.

## Variables

| Address | |
|---|---|
| `0x02159540` | address of the [save data](save_data.md): flags, party, Bits, bag |
| `0x02173614` | the heap that `heap_alloc` uses |
| `0x0223271C` | position in the running [battle effect](battle_animation.md) |
| `0x02232768` | state of saving and loading |
| `0x02232828` | state of the save chip |
| `0x022328F0` | [scripts](script_vm.md), see below |
| `0x022366E0` | id of the field task of each screen (inferred). `actor_...` functions find the [characters](field_movement.md) through it, at +0x3C of the task |
| `0x0223BBA0` | field screen: panels of the lower screen |
| `0x0223AFF0` | quest counter |
| `0x0223B3A8` | DigiReport |

| Address | Scripts |
|---|---|
| `0x022328F0` | address of the running map script |
| `0x022328FC` | address of the data for the next battle: enemies, background, music |
| `0x02232904` | address of the script task that is running now (`script_get_context`) |
| `0x02232910` | uid of the Digimon the script made or chose last (u64) |

| Address | Battle (overlay 2) |
|---|---|
| `0x0225F900` | state of the battle |
| `0x0225FB7C` | twelve [units](battle.md) of 0x114 bytes |
| `0x0226086C` | the action being carried out (inferred) |

Function names are in `symbols/`, and what a listing says about an address is in its comments ([asm](asm.md)).
