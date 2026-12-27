# Text / message system

## Files
`data/MSG/MESPAK00-05.PAK` hold the game text as NUL-terminated, 4-byte aligned Shift-JIS
(English patch). A pointer table at the start of each pack points to the strings.
`text/MESPAK0N.tsv` holds them as editable source.

## Editing text
Edit `text/MESPAK0N.tsv` and run `make`. Each line is `<message id> TAB <text>`:

| Pack | Ids | Used by |
|---|---|---|
| 00 | decimal | name ids in `data/items.txt`, `data/skills.txt`, ... |
| 01 | `<page>:<index>` | menus; each screen loads its own page |
| 02 | decimal, 100 per page | Digimon descriptions |
| 03 | hex, 200 per page | `say` and `choice` in `data/scripts` (`say_93 9, 0x19A, 0xF2` shows message `0xF2`) |
| 04 | decimal, 50 per page | description ids; Digivolution conditions (id = species id) |
| 05 | hex, 100 per page | lines spoken by your Digimon: 6 personalities x 151 messages (`digimon_say_159` in `data/scripts`) |

- `\n` is a line break. A space at the end of a string is written `\u0020`, because many editors strip it.
- To find where a line is used, search `data/scripts/` for it. `make comments` refreshes that text after your edits.
- Do not delete or renumber lines; leave the text empty instead.
- New messages take the next free ids at the end of a file (pack 03: `0x12D1` to `0x1387`), or of a page in pack 01.
  The game keeps the number of messages in its code (`COUNTS` in `tools/text_data.py`) and shows "ERROR" for higher ids;
  the build raises that number. Boot-tested with a new message in pack 03.
- `data/evolution_requirements.txt` regenerates the description of each species you edit there. A description also
  edited in `MESPAK04.tsv` keeps your own text.

The build stops at the limits known from the code: 65535 bytes per page (`msg_load_pack` buffer sizes at `0x02121F30`) and
2047 bytes per dialogue message with names filled in (`msg_box_task`, buffer of 0x800). Many menus copy text into smaller
buffers that are not mapped, so for other strings it only warns when one is longer than the originals. It also warns
about over-long lines and characters the original text never uses. Check those strings in the game.

Boot-tested: a longer item name (message 1619, "Test Bandage") and a longer opening line (pack 03, message 0) both display.

## Code
| Address | Name | Role |
|---|---|---|
| 020A5658 | `msg_load_pack` | loads a pack into a 24-byte slot; `"/MSG/" + MESPAKnn.PAK` built with `sprintf` |
| 02153694 | `msg_pack_name_table` | pack index -> filename (00,01,02,03,04,05) |
| 020A4940 | `msg_expand_escapes` | expands `^X` escapes into an output buffer |
| 020A4B64 | `msg_append_string` | appends a string to the output buffer |
| 020A51A4 | `msg_name_slot_ptr` | name slot N (42-byte entries) |
| 020ADA98 | `get_player_name_ptr` | player name (save data + 0x3B4) |
| 0202EA30 | `text_next_char` | reads next char (handles 2-byte codes) |
| 0201E7AC | `sprintf` | |
| 020A59C8 | `msg_alloc_slot` | first free slot of 8 (-1 if none) |
| 020A586C | `msg_get_string` | slot, index -> pointer to string in the loaded pack |
| 020A58A0 | `msg_get_string_paged` | like above; reloads the right page (`index / page_size`) first |
| 020A591C | `msg_set_page_size` | strings per page for a slot |
| 020A5818 | `msg_free_slot` | frees the pack buffer |
| 02106490 / 021066A8 / 02106554 | `msg_setup_pack3_slot6` / `msg_setup_pack5` / `msg_setup_pack4` | load a paged pack (page sizes 200 / 100 / 50) |

`msg_load_pack(slot, pack, page, mode)`: the third argument is a page number into the pack.

## Escape codes (`^` + char)
| Code | Meaning |
|---|---|
| `^0`..`^9` | name slot N: 42-byte NUL-terminated strings at 0x022329A0 + 42*N (`msg_name_slot_base_ptr`). Verified live: slot 0 = player name ("Shuu"), slot 1 = "boy" |
| `^P` `^p` `^O` `^o` | player name |
| `^N` `^n`, `^I` `^i`, `^B` `^b` | fixed name entries at 0x02232920 / 0x0223294A / 0x02232974 (exact meaning unconfirmed) |
| `^T` `^t` | icon/item entry (0x18 bytes) |
| `~xx` | skips the next two characters |

## Verified at runtime (melonDS + GDB)

`msg_expand_escapes(r0=input text, r1=output buffer, r2=size, r3=?)` was hit on the name-entry confirmation.
Input `So you're a ^1.\nIs your name ^0?` expanded to `So you're a boy.\nIs your name Shuu?`.
The `^N/^I/^B` entries at 0x02232920.. were empty in that scene, so their purpose is still unconfirmed.

## Dialogue box typewriter (traced)

`script_say_setup` (`0x0209FCFC`, called by op 93 `say`) builds the dialogue window and starts the message-box
task `msg_box_task` (`0x020A4C54`, created by `msg_box_task_create` `0x020A4BB8`). The task is a state machine
keyed on `task+0x20/0x24`:

| State | Work |
|---|---|
| 0 | allocate a 0x800 buffer, `msg_expand_escapes` the message into it |
| 0xC8 | `msg_count_page_chars` (`0x020A48C4`) counts the characters of the next page into `task+0x58`; the per-frame reveal count goes to `task+0x5C` |
| 0xC9 | every 4 frames draws the page with `Sub_0208927C(window, 0, 0, first_char, count, text)`; `task+0x38` advances by `count` until the draw returns bit `0x40000000` (page finished). A pressed button sets `count` to the remaining characters |
| 0xCA, 0x190, 0x1A4 | "next page" arrow and wait for a button |

The reveal count (`0x020A4DA8`) is `-1` (a limit of `<= 0` means "no limit" in the text renderer `Sub_02088814`)
when the window flag `0x8` is set, otherwise `1`, so normal dialogue types one character per 4 frames.
