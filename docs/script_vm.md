# Event script VM (ARM9)

Scripts come from `SCRIPT_DATA_ROM.PAK` (see `data_formats.md`). They are run by a
bytecode interpreter in ARM9 at `0x0209CAC4`-`0x020A48xx`.

- `script_run` (0x0209CFC0) is the task entry. The task state is at `ctx+0x24`
  (200 = running, 400 = waiting on a callback stored at `ctx+0x98`, with the expected
  result at `ctx+0x9C`). While `ctx+0x20 & 0x10` is set it fetches `u32 opcode` from
  `*(ctx+0x50) + *(ctx+0x54)` (code base + byte pc), advances pc by 4 and calls
  `handler[opcode]`.
- The handler table is 199 pointers at `0x02153074` (`script_op_NNN` in the symbols).
- `script_get_context` (0x0209CB00) returns the current script context (global + 0x14).
- `script_read_arg` (0x0209CAC4) reads the next `u32` operand and advances pc; values
  below `-0x7FFFFFF8` are variable references resolved through `ctx+0x78+index*4`.
- Handlers are named `script_op_<index>` with a suffix when the purpose is clear
  (`exit`, `jump`, `wait_frames`, `flag_test` via `event_flag_test` 0x020AD0DC, `obj_*`,
  `spawn_task`, `msg_setup`, `touch`). Everything else is only known by index.

## Bytecode format and disassembler

`tools/script_dis.py` (`make scripts`, output in `extracted/scripts/NNNN.txt`) decodes
every `SCRIPT_DATA_ROM` entry; `tools/script_ops.py` holds the opcode table.

- File header (`"daeh"`): `u32 entry_pc, code_end, file_size`, then constants
  (10000, 1001, 6, 7), counts and table offsets. Code runs from `entry_pc` (usually
  `0x20`) to `code_end`; after `code_end` come data tables (records of position/trigger
  shorts looked up by id via ARM9 `0x0209E4BC`).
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

Control flow and flag ops are named (`if_var_goto` 21, `flag_goto` 47, `flags_all_goto`
48, `flags_any_goto` 49, `flag_set` 45 / `flag_clear` 46 using
`event_flag_set`/`event_flag_clear` on the same bit table as `event_flag_test`,
`spawn_slot` 22, `wait_frames` 11, `screen_fade` 86 / `wait_fade` 87,
`set_handler` 55). Dialogue: `textbox_open` (90), `say` (93: `actor_id, portrait?, message_id`) and
`textbox_close` (92) bracket every line of speech, and `msg_setup` (110) is a choice
box with four message ids. Message ids index `MESPAK03` (pack 3): page = id / 200, string =
id % 200 (page entry = `u32 0, u32 count`, then `u32` offsets from the page start).
`script_dis.py` prints the resolved text under these ops when `extracted/data/MSG` exists.
Actor ops: `actor_place` (77: actor, ?, position-table id, ...) puts an actor at a table position, `actor_move_rel` (76) offsets it, `wait_actor_idle` (78) waits for it; `warp` (70, tentative) loads another scene.
`actor_anim` (114) is a tentative name: it runs on actor `a0` just before each `say`.

Most actor/sprite/camera ops are only known by number; their operand
counts are right but their meaning is not yet identified.

Tentative names from the handlers' behaviour and how scripts use them (operand meanings are partly guessed):
`sound_play` (43: id; ids >= 10000 stop id-10000 instead) and `sound_wait` (44: id; rewinds the pc until the
sound manager at `0x0208C3C0` reports it finished), `actor_spawn` (53: creates an actor at a position-table
entry with x/y offsets and flag bits; `0x020AB25C`), `party_actors_place` (125: creates an actor for each of the
five party slots that is occupied; `0x020A1F0C`) and `actor_move_to_part` (127: moves actor part a0 to where
part a2 of group a4 is, at speed a3; `0x020AB5A8`, followed by `wait_actor_idle`).

## Editable script source (`data/scripts/NNNN.s`)

Every script is also committed as assembler-style source, one file per `SCRIPT_DATA_ROM.PAK`
entry, and `make build` assembles them back into the ROM (`tools/script_asm.py`). It runs before the
`gifts`/`item_gifts`/`battles` tables, which patch operands in the same files and therefore win on
conflict. Unedited sources rebuild the original bytes exactly (`script_asm.py verify` checks all
343 scripts).

```
L0044:
    op149                  1
    if_var_goto_21         L0064, 1, 3
    goto_10                L0044
```

- The number after the last `_` of a mnemonic is the opcode; `opNN` is used for opcodes without a
  name. Operands are numbers, variables (`v0`-`v7`) or labels.
- `.word` / `.byte` lines hold the header, data tables and code not reachable from any entry point.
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

## Handler table
| Op | Handler | Notable calls |
|---:|---------|---------------|
| 0 | 0x0209D3C4 |  |
| 1 | 0x0209D440 |  |
| 2 | 0x0209D458 |  |
| 3 | 0x0209D470 |  |
| 4 | 0x0209D488 |  |
| 5 | 0x0209D4BC |  |
| 6 | 0x0209D4D4 |  |
| 7 | 0x0209D4F4 |  |
| 8 | 0x0209D524 |  |
| 9 | 0x0209D548 |  |
| 10 | 0x0209D56C |  |
| 11 | 0x0209D3EC |  |
| 12 | 0x0209D584 |  |
| 13 | 0x0209D5B8 |  |
| 14 | 0x0209D690 |  |
| 15 | 0x0209D70C |  |
| 16 | 0x0209D730 |  |
| 17 | 0x0209D754 |  |
| 18 | 0x0209D780 |  |
| 19 | 0x0209D7AC |  |
| 20 | 0x0209D7D0 |  |
| 21 | 0x0209D80C |  |
| 22 | 0x0209D908 | task_find_by_id |
| 23 | 0x0209D974 | task_find_by_id |
| 24 | 0x0209D9E8 |  |
| 25 | 0x0209DA08 |  |
| 26 | 0x0209DA28 |  |
| 27 | 0x0209DA94 |  |
| 28 | 0x0209DB08 | task_find_by_id |
| 29 | 0x0209DB34 | task_find_by_id |
| 30 | 0x0209DB6C |  |
| 31 | 0x0209DB70 |  |
| 32 | 0x0209DB74 | mode_change |
| 33 | 0x0209DB90 |  |
| 34 | 0x0209DBB4 |  |
| 35 | 0x0209DBF8 |  |
| 36 | 0x0209DC08 |  |
| 37 | 0x0209DC3C |  |
| 38 | 0x0209DC4C |  |
| 39 | 0x0209DC58 |  |
| 40 | 0x0209DC64 |  |
| 41 | 0x0209DC74 |  |
| 42 | 0x0209DCE0 |  |
| 43 | 0x0209DD0C |  |
| 44 | 0x0209DD50 |  |
| 45 | 0x0209DD80 |  |
| 46 | 0x0209DD90 |  |
| 47 | 0x0209DDE0 | event_flag_test |
| 48 | 0x0209DE20 | event_flag_test |
| 49 | 0x0209DE7C | event_flag_test |
| 50 | 0x0209DEE4 | event_flag_test |
| 51 | 0x0209E018 | obj_destroy |
| 52 | 0x0209E0C4 | event_flag_test |
| 53 | 0x0209E1E4 | event_flag_test, func_0x0223ed40 |
| 54 | 0x0209E3A8 | event_flag_test |
| 55 | 0x0209E60C |  |
| 56 | 0x0209E624 |  |
| 57 | 0x0209E5C0 |  |
| 58 | 0x0209E5F8 |  |
| 59 | 0x0209E660 | obj_create, obj_destroy |
| 60 | 0x0209E814 |  |
| 61 | 0x0209E84C |  |
| 62 | 0x0209E884 | obj_set_position |
| 63 | 0x0209E8B8 |  |
| 64 | 0x0209E930 | alloc_count_inc, heap_alloc |
| 65 | 0x0209E8F8 |  |
| 66 | 0x0209EAD0 | obj_flags_set |
| 67 | 0x0209EAF8 | obj_flags_clear |
| 68 | 0x0209EB64 | gfx_draw_clipped |
| 69 | 0x0209ECE4 | event_flag_test |
| 70 | 0x0209ED88 |  |
| 71 | 0x0209EE90 |  |
| 72 | 0x0209EEAC |  |
| 73 | 0x0209EFBC |  |
| 74 | 0x0209EEE0 |  |
| 75 | 0x0209EFE8 |  |
| 76 | 0x0209F10C |  |
| 77 | 0x0209F1B4 |  |
| 78 | 0x0209F224 |  |
| 79 | 0x0209F278 |  |
| 80 | 0x0209F2BC |  |
| 81 | 0x0209F2F8 |  |
| 82 | 0x0209F320 |  |
| 83 | 0x0209E38C |  |
| 84 | 0x0209F408 |  |
| 85 | 0x0209F424 |  |
| 86 | 0x0209F484 |  |
| 87 | 0x0209F50C |  |
| 88 | 0x0209F538 |  |
| 89 | 0x0209EBF8 | gfx_draw_clipped |
| 90 | 0x0209F604 | alloc_count_inc, func_0x0223ed64, gfx_draw_clipped, heap_alloc, obj_create, obj_destroy, obj_flags_set, resource_ref_acquire |
| 91 | 0x0209F984 |  |
| 92 | 0x0209F9A4 | alloc_count_dec, heap_free |
| 93 | 0x0209FCAC |  |
| 94 | 0x020A029C |  |
| 95 | 0x020A0330 |  |
| 96 | 0x020A0360 | obj_destroy, task_create |
| 97 | 0x020A0D00 |  |
| 98 | 0x020A0D18 |  |
| 99 | 0x020A0D2C | event_flag_test, func_0x02264100 |
| 100 | 0x0209E7EC | obj_destroy |
| 101 | 0x020A0BA0 |  |
| 102 | 0x020A0C20 |  |
| 103 | 0x020A0CAC |  |
| 104 | 0x020A0CC8 |  |
| 105 | 0x020A0CE4 |  |
| 106 | 0x020A0E2C |  |
| 107 | 0x0209ECC4 |  |
| 108 | 0x0209ECD4 |  |
| 109 | 0x020A0E74 | task_create |
| 110 | 0x020A1108 | msg_setup_pack3_slot6 |
| 111 | 0x020A12CC | touch_get_x, touch_get_y |
| 112 | 0x020A13BC | touch_get_x, touch_get_y |
| 113 | 0x020A1480 |  |
| 114 | 0x020A14E0 |  |
| 115 | 0x020A1514 |  |
| 116 | 0x020A17DC | obj_destroy, task_create |
| 117 | 0x020A1B20 |  |
| 118 | 0x020A1B10 |  |
| 119 | 0x020A15D4 | task_create |
| 120 | 0x020A1B30 | obj_destroy, task_create |
| 121 | 0x020A1E0C |  |
| 122 | 0x020A1E54 |  |
| 123 | 0x020A1E74 |  |
| 124 | 0x020A1E94 |  |
| 125 | 0x020A1F88 |  |
| 126 | 0x020A1F78 |  |
| 127 | 0x0209F03C |  |
| 128 | 0x0209E71C | obj_create, obj_destroy |
| 129 | 0x020A1FD4 |  |
| 130 | 0x020A2234 | alloc_count_inc, heap_alloc |
| 131 | 0x020A2548 |  |
| 132 | 0x020A2588 |  |
| 133 | 0x020A2680 | func_0x0223ed40 |
| 134 | 0x020A2D84 |  |
| 135 | 0x0209ED58 |  |
| 136 | 0x020A2DB0 |  |
| 137 | 0x020A2E30 | msg_name_slot_ptr |
| 138 | 0x020A2EBC |  |
| 139 | 0x020A2EF0 |  |
| 140 | 0x020A2F14 | obj_destroy, task_create |
| 141 | 0x020A31DC |  |
| 142 | 0x020A3214 |  |
| 143 | 0x020A3234 |  |
| 144 | 0x020A330C |  |
| 145 | 0x020A3274 |  |
| 146 | 0x020A3C04 |  |
| 147 | 0x020A3DE8 |  |
| 148 | 0x020A3E08 |  |
| 149 | 0x020A3E78 |  |
| 150 | 0x020A0348 |  |
| 151 | 0x020A1FE4 |  |
| 152 | 0x020A205C |  |
| 153 | 0x020A2170 |  |
| 154 | 0x020A3F3C | func_0x0223ece8 |
| 155 | 0x020A3F80 |  |
| 156 | 0x020A410C |  |
| 157 | 0x020A4134 |  |
| 158 | 0x020A4170 |  |
| 159 | 0x020A4180 | func_0x0223ed40 |
| 160 | 0x020A4210 |  |
| 161 | 0x020A4248 |  |
| 162 | 0x020A4270 |  |
| 163 | 0x020A487C |  |
| 164 | 0x020A4884 |  |
| 165 | 0x020A488C |  |
| 166 | 0x020A4890 |  |
| 167 | 0x0209EF4C |  |
| 168 | 0x020A4888 |  |
| 169 | 0x020A28DC | func_0x0223ed40 |
| 170 | 0x020A2914 | func_0x0223ed40 |
| 171 | 0x020A2934 | event_flag_test |
| 172 | 0x020A2A18 |  |
| 173 | 0x020A2C24 |  |
| 174 | 0x020A2BF4 |  |
| 175 | 0x020A2C48 |  |
| 176 | 0x020A2CE4 |  |
| 177 | 0x0209F358 |  |
| 178 | 0x0209F384 |  |
| 179 | 0x0209F3CC |  |
| 180 | 0x020A4880 |  |
| 181 | 0x020A3530 |  |
| 182 | 0x020A427C |  |
| 183 | 0x020A3E28 |  |
| 184 | 0x020A4878 |  |
| 185 | 0x020A20E4 |  |
| 186 | 0x020A433C | obj_create, obj_destroy |
| 187 | 0x020A4414 |  |
| 188 | 0x020A4568 |  |
| 189 | 0x020A45C4 |  |
| 190 | 0x020A4894 |  |
| 191 | 0x0209EB20 | task_find_by_id |
| 192 | 0x0209DDA0 | event_flag_test |
| 193 | 0x020A4710 |  |
| 194 | 0x020A47A8 |  |
| 195 | 0x020A47E4 |  |
| 196 | 0x0209F5C0 |  |
| 197 | 0x020A42D8 |  |
| 198 | 0x020A4688 |  |
