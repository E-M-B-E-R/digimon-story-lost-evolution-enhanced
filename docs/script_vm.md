# Event script VM (ARM9)

Scripts come from `SCRIPT_DATA_ROM.PAK` (see `data_formats.md`). They are run by a
bytecode interpreter in ARM9 at `0x0209CAC4`-`0x020A48xx`.

- `script_run` (0x0209CFC0) is the task entry. The task state is at `ctx+0x24`
  (200 = running, 400 = waiting on a callback stored at `ctx+0x98`, with the expected
  result at `ctx+0x9C`). While `ctx+0x20 & 0x10` is set it fetches `u32 opcode` from
  `*(ctx+0x50) + *(ctx+0x54)` (code base + byte pc), advances pc by 4 and calls
  `handler[opcode]`.
- The handler table is 199 pointers at `0x02153074` (`script_op_NNN_...` in the symbols).
- `script_get_context` (0x0209CB00) returns the current script context (global + 0x14).
- `script_read_arg` (0x0209CAC4) reads the next `u32` operand and advances pc; values
  below `-0x7FFFFFF8` are variable references resolved through `ctx+0x78+index*4`.
- Handlers are named `script_op_<number>_<name>` in `symbols/arm9.sym`, with the names of `tools/script_ops.py`.

## Bytecode format and disassembler

`tools/script_dis.py` (`make scripts`, output in `extracted/scripts/NNNN.txt`) decodes
every `SCRIPT_DATA_ROM` entry; `tools/script_ops.py` holds the opcode table.

- File header (`"daeh"`): `u32 entry_pc, code_end, file_size`, then constants
  (10000, 1001, 6, 7), counts and table offsets. Code runs from `entry_pc` (usually
  `0x20`) to `code_end`; after `code_end` come the points and areas of the map
  (`docs/maps.md`); `file_size` is really the offset of the areas.
- Code is a stream of `u32` words: opcode, then its operands. An operand below
  `-0x7FFFFFF8` is a variable reference `v0..v7` (`ctx+0x78+n*4`). Jump, call and
  spawn operands are byte offsets into the same file.
- Operand counts come from the number of `script_read_arg` calls in each handler.
  Variable-length: ops 48/49 take `2+2n` operands (`n` = second operand), op 90 takes 2
  more when operand 2 has bit 0 set, op 110 takes 2 more when operand 2 has `& 0x7C0`.
- Flow ends at `exit` (0), `jump` (1), `ret` (7) and `goto` (10). `call` (6) pushes the pc on an
  8-deep stack (`ctx+0x58..0x74`). Wait ops rewind the pc to re-execute themselves.
- Some entry points are not referenced by the script itself (the engine starts them
  from event tables), so the disassembler also decodes gaps after terminators and marks
  them `not referenced in this file`.
- Validation: all 343 script files decode with no bad opcode, no overlapping
  instruction and every jump target inside the code, and the code region
  (`entry_pc`..`code_end`) is fully covered. Table entries that name an address operand
  were checked against the decoded block starts.

What each command does is listed in [script_commands](script_commands.md). Details that do not fit there:

- `textbox_open` (90), `say` (93) and `textbox_close` (92) bracket every line of speech, and `actor_set_pose` (114) runs on the
  speaker just before each `say`. A message id of `say` and `choice` (110) indexes `MESPAK03` (pack 3): page = id / 200,
  string = id % 200 (page entry = `u32 0, u32 count`, then `u32` offsets from the page start).
- `digimon_say` (159) lets a Digimon speak: with mode 1 the message is in `MESPAK05`, and the engine adds 151 x the byte at +0x20
  of the Digimon's record (offset table `0x02153068`), which looks like its personality: the pack holds 6 versions of 151
  messages. The comment shows the first; the others are at id + 151, + 302, + 453, + 604 and + 755. Mode 0 reads `MESPAK03`.
- An event begins with `control_off` (58) and ends with `control_on` (57), `set_handler 0` (55), `ret`.
- Commands that open a screen (menu, shop, naming, saving, ...) go through `script_open_screen` (`0x020A3658`): start function,
  function that tells when it is over, and a four-letter tag. The script waits until it has closed.

## Editable script source (`data/scripts/NNNN.s`)

Every script is also committed as assembler-style source, one file per `SCRIPT_DATA_ROM.PAK`
entry, and `make build` assembles them back into the ROM (`tools/script_asm.py`). The
`gifts`/`item_gifts`/`battles` tables list operands of the same files: an edit in either place is kept, and
two different edits of the same operand stop the build. Unedited sources rebuild the original bytes exactly (`script_asm.py verify` checks all
343 scripts).

```
L0044:
    title_screen_149       1
    if_var_21              L0064, 1, 3
    goto_10                L0044
```

- The number after the last `_` of a command is its opcode, and only that number is read. `opNN` works too. Operands are numbers, variables (`v0`-`v7`) or labels.
- `;= "..."` comments show what an operand means: the text of `say`, `choice` and `digimon_say`, and the names in `give_item`,
  `if_item`, `give_digimon`, `scan_rate_set`, `battle_enemies` and `warp`. Search `data/scripts/` for a sentence to find its scene.
  After editing `text/`, `data/` or `symbols/flags.txt`, run `make comments` to refresh them. It only rewrites the `;= "..."` part and the names of the commands, so your own
  `; comments` are safe, and comments never change the ROM.
- `.point` and `.area` lines are positions on the map (`docs/maps.md`).
- `.word` / `.byte` lines hold the header and code not reachable from any entry point.
- Original code cannot move: the engine starts some blocks by address without any reference in the
  script, so a label named after an original offset (`L0044`) must stay at that offset (the assembler
  checks this). Operands and same-size instruction swaps can be edited anywhere.
- To add code, put it after the last original instruction and before the `.data` line under a label
  of your own, and jump to it from an existing instruction (for example replace a 12-byte
  `give_item_121` with `jump_1 my_hook` + `.word 0`, and end the hook with `jump_1` back to the next
  original instruction, which needs an `Lxxxx:` label). The assembler moves the data tables behind
  the new code and updates the two header words (`code_end` at +8 and the table end at +12) that locate
  them. Nothing else was found that points into the tables; a script must stay within 0xFA74 (64116) bytes, the engine's load buffer (literal in the loader `0x0209CBFC`; the assembler enforces it), which leaves script 9 (64114 bytes) no room. Boot-tested: scripts 2 and 6 grown by 16 bytes load fine. Growing script 9 past it made the save fail to load (black screens).
- `make export` writes a fresh copy to `build/export/scripts` for comparison with your edits.
