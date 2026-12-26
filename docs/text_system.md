# Text / message system

Findings from Ghidra analysis of `arm9_02000000.bin` (names are Ghidra labels, addresses are RAM).

## Files
`data/MSG/MESPAK00-05.PAK` hold the game text as NUL-terminated, 4-byte aligned ASCII
(English patch). A pointer table at the start of each pack points to the strings.
`tools/extract_strings.py` dumps them to `text/*.tsv`.

| Pack | Content (observed) |
|---|---|
| 00 | names: places, items, boards, Digimon trees |
| 01 | hints / directions |
| 02 | Digimon descriptions |
| 03 | story dialogue (largest) |
| 04, 05 | more dialogue and UI text |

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
when the window flag `0x8` is set, otherwise `1`, so normal dialogue types one character per 4 frames. Forcing
`-1` does **not** work for multi-page messages: the task adds the reveal count to its position (`task+0x38`) and only
leaves state 0xC9 once the position reaches the page count (`task+0x58`), so a count of `-1` redraws forever and the
later boxes of a speaker get skipped. `patches/30_instant_text.py` therefore uses `task+0x58` itself (`ldreq r0, [r5, #0x58]`),
which draws the whole page in one step and advances normally.
