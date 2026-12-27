# Contributing

There are two ways to use this project.

* **Your own hack:** fork it and change whatever you like. You do not need to send anything back. Start with
  [the tutorial](docs/tutorial.md).
* **Improving the project for everyone:** names, documentation, tools, or finding out what an unknown value does. This page is about that.

## What belongs here

This repository is a hack: `make` gives the enhanced game, not the original ROM.

* Changes to the game go in `src/enhanced/`, one file per feature, or in `data/` and `text/`. List them in the [README](README.md).
* Names, documentation and tools that are not about this hack belong in the
  [disassembly](https://github.com/E-M-B-E-R/digimon-lost-evolution-english-disassembly), which must always build the original ROM.
* `asm/` stays unedited here, so that updates merge without conflicts.

## Never add these

* A ROM, a save file, or anything from `extracted/` or `build/`. Git ignores them; do not force them in.
* Code or data from leaked or official Nintendo or Bandai Namco source material. Everything here comes from studying the game itself.

## Before you send a pull request

    make            # then try the ROM in an emulator
    make verify     # asm/ still matches the ROM
    make check      # extracting and rebuilding still gives the original
    make tables     # if you changed a table tool

If you changed a tool in `tools/`, also make a small edit of the kind it handles, build it and look at it in an emulator. In the pull
request, say what you tested and what you did not.

By sending a pull request you agree that your own work in it is published under the [MIT license](LICENSE).

## Naming and documenting

* Function names go in `symbols/<module>.sym` (`<hex address> <name>`), then `make asm` updates the listings. Do not rename by hand in
  `asm/`: the next `make asm` would undo it. See `docs/asm.md`.
* Say how you know. "Changed 5 to 50 and the damage went up" and "guess from the neighbouring values" are both fine, as long as the
  reader can tell which it is. Unknown fields stay `unk_XX`.
* Documentation describes what the game does and how the files work.
* When you find out what a field of `data/*.txt` means, rename it in its tool (`tools/enemy_data.py`, ...), run `make export`, and copy the
  result from `build/export/` to `data/`.

## Updating a fork

    git remote add upstream https://github.com/E-M-B-E-R/digimon-lost-evolution-english-disassembly.git     # once
    git fetch upstream
    git merge upstream/main
    make

Commit your work first. If a data file has a conflict because its layout changed, see the end of `docs/data_tables.md`.
If only field names changed (`unk_14` became `trait_2`), keep your version: old names still work. The files in `asm/` are generated, so after
a conflict there take the upstream version (`git checkout --theirs asm`) and make your edits in it again.

Commands in `data/scripts/` have new names, which touches almost every line. If your fork has edited scripts, give them the
new names *before* the merge. Then only the lines you edited conflict, and there you keep your version:

    git checkout upstream/main -- tools
    make comments
    git commit -am "Use the new script command names"
    git merge upstream/main

## Reporting a problem

Include the command, everything it printed, your system, and `python3 --version`. Describe the edit, but do not attach a ROM.
