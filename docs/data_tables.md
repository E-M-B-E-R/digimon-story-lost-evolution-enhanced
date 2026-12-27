# Named-field tables

`data/enemies.txt`, `data/items.txt`, `data/item_effects.txt`, `data/skills.txt` and `data/species.txt` share one
format (`tools/records.py`):

```
enemy 0  # Numemon
    species            Numemon
    level              5
    hp                 90
    skill_1            Hydro Water
    skill_2            none
```

* A record starts with the table's word and an id. Its fields follow, one per line. `#` starts a comment.
* Numbers are decimal or `0x` hex. Some fields also take words, such as `stage rookie` or `category weapon`; a
  wrong word stops the build and lists the ones allowed.
* Species and skills can be written by name (upper or lower case) or by number. When several entries share a name,
  only the number works. `none` empties a skill slot.
* Names are the original game's. If you rename something in `text/MESPAK00.tsv`, the new name works too, and the old
  one keeps working. If a name fits both, the original meaning wins.
* New enemies and skills can be added after the last one, see [adding_content](adding_content.md).
* Fields and records you delete keep the original game's value.
* `families` (who can equip an item) takes any of `mythical`, `beast`, `angel`, `demon`, `water`, `machine`,
  `bird`, `insect` and `plant`, separated by spaces, or `all` or `none`.
* The `amount` of a consumable is a number (`300`) or a percentage of the maximum (`50%`).
* `unk_XX` fields are not understood yet. `XX` is the byte offset in the record, in hex.
* Bad lines stop the build. Each is listed with its file and line number.

The comment after a record's id is only a label and is not updated when you edit the record.

`data/item_effects.txt` holds one list per item category, so its records start with `consumable`, `weapon`, `guard`,
`farm_goods`, `digiplate`, `digiplate_link` or `key_item`. The number is the item's `effect` in `data/items.txt`, not
the item id; the comment shows the item.

What the fields mean: `docs/enemies.md`, `docs/items.md`, `docs/skills.md`, `docs/digimon_data.md`.

## What the build checks

All files in `data/` are checked while they are read. The build stops and lists every bad line (up to 20 of a file) when

* an id does not exist: item 0-952, species 0-375, enemy 0-581 and your new ones, script, shop list, drop row, map row, message;
* a number does not fit its place in the ROM, or is outside the limits known for the game (level 1-99, drop chance 0-1000);
* a line has too few or too many values, or the same id is there twice.

It goes on but prints a `WARNING` for things that work and are probably a mistake: skill chances that do not add up to 100, and ids in
`data/scripts/` that do not exist, when the original script does not have the same one.

The original game passes all of these. The limits are in `tools/checks.py` and in the tool of each file. If you find a value that
works in the game although the build refuses it, change the limit there. Fields called `unk_` are only checked for size.

The build also compares the ROM with `rom.sha1` before it starts, because every address in this project belongs to that one file.

## Forks with the old layout

These files used to be rows of numbers (`0 122 0x0502 90 ...`). `make convert` rewrites such files with named fields
and keeps your edits and comments. The old files are kept in `build/table_backup/`.

When you merge this version into a fork that edited one of these files, git reports a conflict in it. Take your own
version, then convert it:

```
git checkout --ours data/enemies.txt
make convert
git add data/enemies.txt
```

(In a rebase, `--ours` and `--theirs` are swapped.) Do the same for a file you edited even if git reports no conflict
but the build says it uses the old layout.
