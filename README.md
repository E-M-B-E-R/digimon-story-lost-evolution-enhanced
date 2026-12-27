# Digimon Story: Lost Evolution (English patched) – enhanced

A quality-of-life ROM hack of `Digimon Story - Lost Evolution Patched.nds` (game code `BLEJ`), plus the
disassembly/tooling it is built with. The ROM itself is **never committed** (`*.nds` is git-ignored);
you build the hacked ROM from your own copy.

## Features
**Battle animations run 2x faster:** move effects, turn-order plates, status signs, damage numbers, HP panel slides,
enemy deaths and the fixed waits between them. Other Digimon sprite animations and text banners keep their normal speed.

| Feature | Patch |
|---|---|
| Dialogue/speech-bubble text appears instantly instead of one letter at a time | `patches/30_instant_text.py` |
| HP/MP bars drain 8x faster | `patches/40_fast_hp_bars.py` |
| Battle move/effect animations play 2x faster (Digimon sprites keep their normal speed) | `patches/50_fast_battle_moves.py` |
| Battle flow is 2x faster: fixed battle waits and result-screen counters are halved (Digimon idle animation unchanged) | `patches/55_fast_battle_waits.py` |
| Turn-order plates, status signs ("ATTACK DOWN!", MISS, CRITICAL!...), damage numbers and HP panel slides play 2x faster | `patches/57_fast_battle_ui.py` |
| Enemy Digimon death animation plays 2x faster | `patches/58_fast_death.py` |
| Player and the partner Digimon following it walk 2x faster on the field (NPCs and cutscene movement unchanged) | `patches/56_fast_walk.py` |
| Scan data gained per scan is 6x | `patches/60_double_scan.py` |
| EXP from defeating enemies is multiplied by 8 | `patches/70_double_exp.py` |
| Bits (money) from battles and quests is doubled (also positive script rewards) | `patches/80_double_bits.py` |
| Three encounter-control key items (below) | `patches/90_encounter_items.py` |

### Encounter items
A new game starts with three items in the **Key Items** list (Menu -> Items -> Key Items):

1. Highlight the item with the D-pad and press **A** (it is not consumed; stylus taps do nothing).
2. Each item does the following. Using an item that is already in effect does nothing.

| Item | Effect |
|---|---|
| `increase` | Wild encounters happen 8x as often. |
| `disable` | No random encounters at all. |
| `reset` | Back to the normal rate (this also re-enables encounters after `disable`). |

The state is saved with the game. The items are only granted when a **new game** is started; an old save
made before this patch will not contain them.

## Building the ROM yourself
You need Linux/macOS with `python3` (with `venv`), `make` and `git`, plus your own copy of the English-patched
ROM (game code `BLEJ`, SHA-1 `085f670ee12c7c20c06ba7930958f96d4b590690`, also in `rom.sha1`).

1. Clone the repository and enter it:
   `git clone https://github.com/E-M-B-E-R/digimon-story-lost-evolution-enhanced.git && cd digimon-story-lost-evolution-enhanced`
2. Verify your ROM: `sha1sum "/path/to/your.nds"` must print the SHA-1 above.
3. Copy it into the repo root under this exact name:
   `cp "/path/to/your.nds" "Digimon Story - Lost Evolution Patched.nds"`
   (or pass `ROM=/path/to/your.nds` to `make`).
4. Create the Python environment (installs capstone and keystone): `make setup`
5. Build the hacked ROM: `make patched`
6. The result is `build/patched.nds`. Load it in an emulator (e.g. melonDS or DeSmuME) or flash it to a cart.
   Start a **new game** to get the encounter items.

`make patched` applies every `patches/*.py` that does not set `ENABLED = False`. To build with only some
features, run a single patch:
`.venv/bin/python tools/rompatch.py "Digimon Story - Lost Evolution Patched.nds" out.nds patches/70_double_exp.py`
(patches are independent, except that the stacked git branches build on each other). Details: `docs/patching.md`.

# Disassembly and tooling

Tooling and disassembly for `Digimon Story - Lost Evolution Patched.nds`
(game code `BLEJ`). The ROM itself is **never committed** (`*.nds` is git-ignored);
place your own copy in the repo root (SHA-1 in `rom.sha1`).

## Layout
- `tools/nds.py` – splits the ROM into header, ARM9/ARM7, overlays, FNT/FAT, banner and
  all data files (`extracted/`, git-ignored), and rebuilds a byte-identical ROM.
- `tools/disasm.py` – BLZ-decompresses ARM9 and overlays, disassembles ARM/Thumb by
  recursive descent (unreached bytes become `.word`/`.hword`/`.byte`).
- `tools/organize.py` – splits the listing into functions, classifies and names them
  (hardware registers via constant tracking, BIOS SWIs, CP15, strings, thunk/memcpy/strlen
  shapes, call-graph propagation) and writes chunk files with explanatory comments.
- `tools/pak.py` – unpacks the game's `2.01` PAK archives (LZSS) into
  `extracted/pak/` (`make pak`); formats are described in `docs/data_formats.md`.
- `tools/script_dis.py`, `tools/script_ops.py` – disassemble the event scripts in
  `SCRIPT_DATA_ROM.PAK` into `extracted/scripts/` (`make scripts`); see `docs/script_vm.md`.
- `tools/rompatch.py`, `tools/tables.py`, `patches/` – apply scripted patches (code, data files,
  PAK entries, text) and write a new ROM (`make patched`); table decoders; see `docs/patching.md`.
- `tools/verify_asm.py` – proves the chunked listings are lossless.
- `asm/<module>/` – one directory per binary (`arm9` @0x02000000, `arm7` @0x02380000,
  `overlay9_0000..0005`; overlays 0–2 share RAM base 0x0223BC00, 3–5 share 0x02264100).
  Files are named `NNN_<category>_<start>.s` (e.g. `017_timer_02031E7C.s`);
  `INDEX.txt` lists every function (address, size, category, name) and every file.

### Reading the asm
Each function has a header with category, size, hardware/BIOS/string usage, callees and
caller count. Inline `| note` comments mark hardware registers, BIOS calls, CP15 ops,
strings and function pointers. Names such as `display_02002420`, `strlen_0201E9F8`,
`thunk_...`, `bios_div_...` come from heuristics and are guesses, not ground truth;
`sub_` means unidentified. Categories are applied per function and smoothed along
addresses, so a file is only "mostly" its category.

### Symbols from Ghidra
`symbols/<module>.sym` (`<hex address> <name>`) holds names assigned in Ghidra. Run
`tools/export_symbols.py` with GhidraMCP serving the program (it merges into the file),
then `make asm verify`: `organize.py` uses these names in the listings and `INDEX.txt`.

## Quick start
You need your own copy of the (English-patched) ROM: game code `BLEJ`, SHA-1
`085f670ee12c7c20c06ba7930958f96d4b590690` (also in `rom.sha1`). It is never committed.
```
cp /path/to/your.rom "Digimon Story - Lost Evolution Patched.nds"   # or: make ROM=/path/to/rom.nds ...
make setup     # venv with capstone + keystone
make           # extract, disassemble, verify the listings, rebuild the ROM and check SHA-1
make build     # reassemble asm/ + src/ hooks + data/*.txt  ->  build/asm_rom.nds
make export    # re-export every data/*.txt table from the ROM into build/export/ (data/ untouched)
```
Typical hacking loop: edit `data/*.txt` (encounters, gifts), `asm/` (instructions/data) or
`src/*.s` (new code), run `make build`, boot `build/asm_rom.nds` in an emulator.
`make build` with no edits reproduces the original ROM (SHA-1 above).

## Building a ROM from the asm
`make build` reassembles `asm/` into `build/asm_rom.nds` (an unmodified tree gives a
ROM identical to the original: SHA-1 in `rom.sha1`). Edit `.word`/`.hword`/`.byte` values
directly; to change an instruction, edit its text and delete the hex bytes after the address
(`; 02000222`) - it is then assembled with keystone and must keep its size (pad with `nop`).
Labels may be used as operands. Edited modules are written back uncompressed. See
`tools/build_asm.py`. ARM7 is not rebuilt from asm yet.

### Editable data
`make build` also applies five text files:
- `data/encounters.txt` (`tools/data_text.py export`): map records, drop rows and wild-encounter
  tables of `STAGE_DATA.PAK`. Changing an enemy id changes which Digimon appear (`docs/encounters.md`).
- `docs/battle_animation.md`: how fast HP/MP bars drain (editable float constant) and other battle timers.
- `data/item_gifts.txt` (`tools/item_gifts.py export`): every constant `give_item` (op 121) site in the event scripts.
- `data/scripts/*.s` (`tools/script_asm.py export`): every event script as editable assembly; `make build` re-assembles them (code can be appended, see `docs/script_vm.md`).
- `data/gifts.txt` (`tools/gifts.py export`): every `give_digimon`/`scan_rate_set` in the event
  scripts (starters, partners, farm friends) with its species and level operands.
- `data/items.txt` (`tools/item_data.py export`): the 953 item records (name, price, ...; `docs/items.md`).
- `data/shops.txt` (`tools/shop_data.py export`): the 12 shop records and 18 stock lists (item ids; `docs/items.md`).
- `data/quests.txt` (`tools/quest_data.py export`): the 52 quest reward records (items, counts, Bits; `docs/items.md`).
- `data/evolution.txt` (`tools/evolution_data.py export`): the 35 Digivolution tree lines and their node grids (`docs/digimon_data.md`).
- `data/evolution_requirements.txt` (`tools/evolution_req_data.py export`): per-species Digivolution conditions (level, stats, friendship, revived/befriended Digimon, items) (`docs/digimon_data.md`).
- `data/item_effects.txt` (`tools/item_effect_data.py export`): the per-category item effect records (heal amounts, equipment stats; `docs/items.md`).
- `data/skills.txt` (`tools/skill_data.py export`): the 650 skill records (`docs/skills.md`).
- `data/enemies.txt` (`tools/enemy_data.py export`): the 582 enemy records (species, level, HP, stats,
  skills, Bits/EXP rewards) that wild enemy ids point to (`docs/enemies.md`).
- `data/battles.txt` (`tools/battles.py export`): the 189 scripted boss/tamer battles (script op 101) and
  which enemy ids stand in each formation slot (`docs/enemies.md`).
- `data/species.txt` (`tools/species_data.py export`): the 376 species stat records (base stats, stage,
  growth class, skill) from ARM9 `0x021325EC`; the species each record belongs to is in the comment.

### Adding code
`src/*.s` (`@free` / `@org` blocks, see `docs/hooks.md`) is assembled by `make build`; new
routines go into the zero-filled ranges of `src/freespace.txt`.

- `@hook <addr>` patches one ARM instruction with a trampoline into your code.
- `@replace <Name> <addr> <size>` replaces a whole function (it moves to free space if it grows).
- `python tools/extract_func.py <module> <Name>` turns an existing function into an editable,
  verified `src/funcs/<Name>.s` (the wild-encounter and reward functions are already extracted).

## Notes / next steps
Next steps for ROM hacking:
1. Free-space ranges passed a marker test in melonDS; keep re-checking as more code is added.
2. Extract and verify more functions (`EncounterStructInit` failed; the battle code in overlay 2 is mostly untouched).
3. Name the remaining battle-setup ops and the other words of the enemy records (levels, skills).
4. More text data exports (skills, items).
5. Automatic relocation of `bl`/literal pools so more functions can grow safely.

Local labels are `loc_XXXXXXXX`; refining names, functions, splitting the ARM9 by
module and building with a real ARM toolchain are future work. The first 0x800 bytes of
ARM9 are the secure-area header, not code.
