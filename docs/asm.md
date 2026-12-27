# The disassembly (`asm/`)

`make` turns `asm/` back into the game's code. Without edits it gives the original bytes.

| Folder | Loaded at | |
|---|---|---|
| `arm9` | `0x02000000` | main program and libraries |
| `overlay9_0000`, `0001`, `0002` | `0x0223BC00` | one of them at a time; 0002 is the battle |
| `overlay9_0003`, `0004`, `0005` | `0x02264100` | one of them at a time |
| `arm7` | `0x02380000` | sound, wireless and touch screen. Not built into the ROM: the build warns if you edit it |

The files are `<module>/<category>/<category>_<start address>.s`. `INDEX.txt` in each folder lists every function (address, size, category,
name) and every file, so search there first.

## Reading it

    Sub_0207D174::
    ; arm at 0x0207D174, 0xA4 bytes
    ; calls: HeapAlloc, AllocCountInc, MiCpuFill8
    ; called from 2 known site(s)
        push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207D174 f8432de9

* After the `;` come the address and the original bytes. Notes behind `|` mark hardware registers, BIOS calls, strings and function pointers.
* A name without an address at the end (`HeapAlloc`) was given by a person or by a rule that has a reason. The reason is in
  `symbols/`.
* A name that ends in its address was made by a program: `Display_02000A78` says only which hardware it touches, and `Sub_` means
  nothing is known. `loc_` is a jump target inside a function.
* The category of a file is a rough guess too.
* The documentation writes names as they are in `symbols/` (`battle_calc_reward`); the listings show the same name as `BattleCalcReward`.
* The first 0x800 bytes of the ARM9 are the cartridge's secure area, not code.

## Editing it

* **Numbers:** change the value of a `.word`, `.hword` or `.byte` line.
* **Instructions:** change the text and delete the hex bytes after the address (`; 02000222`). Labels may be used.
* **More or fewer lines:** inside a function, lines can be added, deleted and moved. A new line has no `; address`. Lines that stay keep
  theirs. See [Functions that change their length](#functions-that-change-their-length).
* Outside of functions every line keeps its `; address`. New functions and tables go into `src/` ([hooks](hooks.md)).

### Functions that change their length
This adds two instructions to `RandRange`:

        ldr      r0, [r2]                 ; 02079200 000092e5
        cmp      r1, #0x64
        movhi    r1, #0x64
        moveq    r1, #1                   ; 02079204 0110a003

The build lays such a function out again (`tools/relocate.py`) and prints its new size and place. If it still fits, it stays where it was.
Otherwise it moves to free space, normally the extra code block of 128 KB ([hooks](hooks.md)), and a jump at the old address leads to it.
Jumps, jump tables and the numbers a function loads are adjusted, and so are the places where other code enters it in the middle. The
flags can be in use where you add a line, as in this example between `movs` and `moveq`: then the new line must not change them.

A jump goes to the place of its label. A line added behind the label runs after the jump, a line in front of it does not.

In new lines:

| | |
|---|---|
| `ldr r0, =0x12345678`, `ldr r0, =ItemGetRecord` | any number or address. The build stores it behind the function, or in a gap of the code if that is too far away |
| `b .loc_0207AABB`, `bl MyFunction` | labels of all listings (not of `arm7`), of `src/`, and your own (`.loop:`) |
| `.word`, `.hword`, `.byte`, `.space`, `.align`, `.ascii`, `.asciz` | data |
| `.ltorg` | stores the numbers of the `ldr` lines before it here. Only needed when the build asks for it |
| `[pc, #8]` | not possible. Use one of the forms above |

A jump table (`addls pc, pc, r0, lsl #2`) is followed by one `b` line for each value. More `b` lines can be added at its end; the `cmp` before
it holds the highest value.

The build stops and says why if a function cannot change its length. That is so for:

* the start-up code before `0x02000C5C`, which runs before the extra code block is loaded (it can change as long as it does not grow),
  and the code at `0x0215C100`-`0x0215C640`, which runs at `0x01FF8000`
* a few functions that calculate a jump into their own code, mostly divisions and the like
* very short Thumb functions, where the jump to the new place does not fit (12 bytes, or 14)

An edited module is stored uncompressed in the ROM.

### When the same thing can be edited in two places
Tables in `data/` are also raw words in `asm/`, gifts and scripted battles are also operands in `data/scripts/`, and functions in
`src/funcs/` are also in `asm/`. Edit whichever you like: the build keeps the edited copy. If both copies are edited differently it stops
and names both places.

## Names

| File | |
|---|---|
| `symbols/<module>.sym` | `<hex address> <name>`: names given by people. They always win |
| `symbols/<module>.auto` | names given by `make names` (`tools/auto_name.py`), each with its reason |
| `symbols/<module>.cmt` | `<hex address> <text>`: a comment shown above the function |

To add names, edit the `.sym` file and run `make asm`, which writes the listings again. It stops if `asm/` holds edits of the game's code,
because they would be lost; `make asm FORCE=1` goes on and keeps the old files in `build/asm_backup/`. `make verify` proves that the
listings still match the ROM.

`make names` also names functions again from the current symbols, so new names lead to more names.

With Ghidra: `extracted/ghidra/` holds the unpacked modules, with the load address in the file name, and
`tools/export_symbols.py` copies names from a running GhidraMCP server into the `.sym` files.

## Tools behind it
`tools/disasm.py` unpacks and disassembles, `tools/organize.py` splits the result into functions, names and files, `tools/verify_asm.py`
compares it with the ROM, `tools/build_asm.py` builds. `tools/extract_func.py` turns one function into an editable file in `src/funcs/`.
