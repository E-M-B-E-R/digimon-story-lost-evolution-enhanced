# Adding new records

Most tables can be longer than in the original game. New records take the next free number, without gaps, and `make` moves the
table to a place with room. Nothing changes for files without new records.

| New | Where | First number | At most |
|---|---|---|---|
| enemy | `data/enemies.txt` | 582 | 2047 in all |
| skill | `data/skills.txt` | 650 | 1023 in all |
| shop, stock list | `data/shops.txt` | shop 12, list 18 | 256 shops, 128 lists of 132 items |
| node of a Digivolution tree | `data/evolution.txt` | after the end of the line's list | 30 in a tree |
| wild encounter stage | `data/encounters.txt` | 113 | |
| drop row | `data/encounters.txt` | 247 | 1020 |
| map | several files, see below | script 0351, map row 262 | 1021 map records |
| song | `sound/music/61_name/` | 61 | 255 |
| message | `text/` | see [text_system](text_system.md) | |

Tables in the game's code move to the extra code block, which they share with your own code ([hooks](hooks.md)): 128 KB in all.
It takes memory from the game's heap, so use only what you need: 56 bytes for an enemy, 34 for a skill.

## Enemies and skills

    enemy 582
        copy               0
        level              50
        skill_1            Test Beam

    skill 650
        copy               12
        name_msg           2672
        effect_a_value     200
        animation          300

`copy` takes every field from an earlier record; the lines after it change some. Without `copy`, all fields must be there.
`animation` is the skill whose battle animation is shown. Without it, that is the skill in `copy`.

A new enemy can be used wherever an enemy id is: `data/encounters.txt`, `data/battles.txt` and scripts. A new skill can be used by its
number, or by its name if `name_msg` is a message with a new name.

## Shops

    list 18 5 6 7
    shop 12 18 1 -1 -1 0

`shop_open_120` opens the new shop by its number. Existing lists can get longer in the same way. The longest original list has 55 items.

## Digivolution trees

The screen shows 5 columns and 6 rows with one node each. The node with kind 255 stays where it is in the file; new nodes take the
numbers after it. `links` says which nodes it is joined to, and the nodes at the other end need their bit as well. Without links, a
node stands alone in its cell. This puts Veemon into the Agumon Tree, between Koromon and Greymon:

    node 0 12 2 3 0 0 117 0xFFFF 0xFFFF 0x00C5    # Greymon, was 0x0085: bit 6, row below, column 1
    node 0 16 2 5 0 0 55 0xFFFF 0xFFFF 0x000E     # Koromon, was 0x000C: bit 1, row above, column 1
    node 0 18 1 4 0 0 78 0xFFFF 0xFFFF 0x0084     # new: bit 2 Greymon, bit 7 Koromon

The bits are listed in [digimon_data](digimon_data.md).

## A new map

1. `data/scripts/0351_name.s`: the script of the map, for example a copy of another one. It starts with a new map id, a number up to
   32767 that no other script has:

        .map 7000

   In the script, `map_load_50` names the row of `data/maps.txt`. Other scripts go there with `warp_70  351, <point>, 0`.
2. `data/maps.txt`: the row, with pictures of its own if you want them:

        map 262
            copy     49
            ground   349
            walls    212

        picture 349
            copy     85

        walls 212
            copy     46

   A new picture starts as a copy of another one and has the same size. Its tiles and palette are its own, too. Draw over it: copy the
   PNG of the original from `extracted/graphics/maps/` to `graphics/maps/0349_name.png`, and the same for `graphics/walls/0212_name.png`.
   A map has one palette for ground and upper picture. When one of them is new, both use its palette; when both are, that of the ground.
   `objects 213` would be a new list of scenery.
3. `data/encounters.txt`: a line `map 7000 262 ...`, after the other maps, with the place name, the music and the wild Digimon.

`make maps` draws the result.

## Songs

`sound/music/61_name/` needs an `info.txt` with `bank <song>`, a song of the game to start from, and usually a `song.txt` or `song.mid`.
Without a `bank.txt` or recordings of its own, the new song plays the instruments of that one. Otherwise it gets a copy of
them, which the files in the folder change. Play it with the number 61, in `data/encounters.txt` or in a script.

## What stays fixed

| | Why |
|---|---|
| species: 376 | the count is in the code in many places, and the save file has room for exactly these |
| items: 953 | the bag has one byte per item and no room left; menus use fixed ranges of ids |
| sounds: 272 | the list of loaded sounds in memory ends there |
| Digivolution lines: 35 | the count is in the code in many places |
| quests: 52 | not studied |
| sprites, DigiPlates, backgrounds | not studied |

These can still be changed. The key items named `ｄａｉｊｉ＿...` are placeholders that no script gives: 851-862, 869-883, 912-917, 936-941 and 946-952.

## In the code

| Table | Lookup | What `make` changes |
|---|---|---|
| enemies `0x0213782C` | `enemy_get_record` `0x020AC8B0` | the function jumps to a small one in the extra block that knows both tables |
| skills `0x0212D9C0` | `skill_get_record` `0x020AC828` | the same, from `0x020AC844` on |
| battle animations | `BTLEFF.BIN` | two more offsets per skill |
| shops `0x0226137E`, list pointers `0x022613BC` | words at `0x0224F8A0`-`0x0224F8B8` | point to copies |
| maps `0x02121F64` | 8 words from `0x020AAA1C` to `0x020AAC78` | point to a copy |
| map ids `0x0215960C` | `0x020B3654`, `0x020B3658`, `0x020B36B4` | point to a copy |
| map records, drop rows | `STAGE_DATA.PAK` | the count in `0x020B35D0` and `0x020B384C`; empty records fill up to a number that fits into the instruction |
| songs `0x02121A60` | `0x0208C0B4`, `0x0208C514` | point to a copy; the count in `0x0208BFEC` and `0x0208C504` |

An edit in `asm/` or `src/` at one of these addresses cannot be combined with new records of that table. The build stops when it sees one.
