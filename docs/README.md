# Documentation

**Start here:** [Tutorial: your first hack](tutorial.md)

## Editing

| Page | |
|---|---|
| [text_system](text_system.md) | dialogue, names, menus; special codes such as the player's name |
| [data_tables](data_tables.md) | the format of the files in `data/`, and what the build checks |
| [adding_content](adding_content.md) | new enemies, skills, shops, maps and songs, and what cannot grow |
| [digimon_data](digimon_data.md) | species, Digivolution, gifts, how a Digimon is stored |
| [enemies](enemies.md) | enemy records, boss and tamer battles |
| [encounters](encounters.md) | wild Digimon, how often battles start, drops |
| [items](items.md) | items, their effects, shops, quests, pickups |
| [skills](skills.md) | skill records |
| [script_vm](script_vm.md) | event scripts: scenes, conditions, warps |
| [script_commands](script_commands.md) | every script command with its operands |
| [flags](flags.md) | event flags: what is known, which are free; [list](flag_list.md) |
| [maps](maps.md) | walls, exits, positions, scenery |
| [graphics](graphics.md) | sprites, DigiPlates, backgrounds, map pictures |
| [sound](sound.md) | music, sound effects, instruments; [list](sound_list.md) |

## Code

| Page | |
|---|---|
| [hooks](hooks.md) | adding your own code and replacing functions |
| [asm](asm.md) | reading and editing the disassembly, naming functions |
| [battle](battle.md) | damage and hit formulas, units in memory, how a turn runs |
| [battle_animation](battle_animation.md) | bars, effects, signs and their timing |
| [menus](menus.md) | menu screens and saving |
| [save_data](save_data.md) | what is where in a save file |
| [memory](memory.md) | addresses of the running game |
| [field_movement](field_movement.md) | how the player, partners and characters move |

## The project

| Page | |
|---|---|
| [patching](patching.md) | sharing a hack, and patches written in Python |
| [data_formats](data_formats.md) | the game's archives and what is in them |
| [CONTRIBUTING](../CONTRIBUTING.md) | how to help, how to update a fork |

## Words used here

| Word | |
|---|---|
| ARM9, ARM7 | the two processors of the DS. The game's own code runs on the ARM9 |
| overlay | code that is loaded only when needed. Overlay 0 holds shops and menus among others, overlay 2 battles |
| address, such as `0x02240214` | where something is in the memory of the running console |
| u8, s16, u32 | a number of 8, 16 or 32 bits; `u` cannot be negative, `s` can |
| boot-tested, verified | seen in the running game |
| inferred | a guess from the data or the code, not tried out |
