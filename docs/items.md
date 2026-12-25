# Item table

953 records of 0x10 bytes at ARM9 `0x021559B0`, read through the getter at `0x020AC8E4`. The index is the item id
used by drop rows (`docs/encounters.md`), shops and scripts. `data/items.txt` (`tools/item_data.py export`) lists
every record with its name; `make build` applies edits.

| word | offset | meaning |
|---|---|---|
| 0 | +0 | low byte = category 0-6 (picks one of seven effect tables, see below); high byte 0x03 |
| 1 | +2 | sub-type / rank 0-6 (inferred) |
| 2 | +4 | name message id (read by `0x0223EDBC`) |
| 3 | +6 | description message id |
| 4-5 | +8 | u32 price: the item detail code (`0x020908BC`..) reads `[rec,#8]` as a whole word, uses it as is when buying and halved (`lsr #1`) when selling. Word 5 is non-zero only above 65535 (not yet boot-tested) |
| 6 | +0xC | index into the category's effect table; `0x020ACC0C` turns it into a pointer at boot (a pointer in RAM, an index in the ROM) |
| 7 | +0xE | always 0 |

## Shops

`data/shops.txt` (`tools/shop_data.py`) covers the shop stock in overlay 0: 12 shop records (5 bytes at `0x0226137E`: four stock-list numbers and a type byte 0/1/2; 0 = consumables, 1 = equipment/farm goods lists, 2 = special) and 18 stock lists of s16 item ids ended by -1 (pointer table `0x022613BC`). The shop id is the operand of script op 120 `spawn_task` (id 0 = the Item Shop in script 6 and 9). Lists are packed tightly, so a list may shrink but not grow. Which list slot is used where (inferred from the shop code at `0x02250110`): slot 0 = menu state 3, slot 1 = state 2, slot 2 = state 8, slot 3 = state 9. The type meanings are inferred from the list contents only and are not boot-tested.

## Quest rewards

`data/quests.txt` (`tools/quest_data.py`) covers `SUBQUEST.PAK` entry 0: 52 records of 0x108 bytes. Script op 172 (handler `0x020A2A18`) hands out the reward when a quest is turned in. Fields: three item ids (s16 at +0x1C/+0x1E/+0x20, -1 = empty) with counts (+0x22/+0x24/+0x26), u32 Bits at +0x28, and a u32 at +0x2C (1500-2500; Tamer Points, passed to `tamer_points_add` by `quest_give_rewards` at `0x020D627C`). Other bytes are preserved. This is how most "Obtained ..." pickups work.

### Item gifts and the starting inventory

Script op 121 (`script_op_121_give_item`, `0x020A1E0C`, operands item id, count) hands out an item: category 4 items go through `0x020AD52C`, everything else through `InventoryAddItem` (`0x020AD428`), then the "Obtained" popup runs. It used to be mislabelled `say_b`. `data/item_gifts.txt` (`tools/item_gifts.py export`) lists the 596 sites with constant operands (the rest use script variables); edit item/count and `make build`. Scripts 4 and 5 hold most of them (they look like debug item rooms).

There is no starting-inventory table: new-game init (`0x020ACD34`) zero-fills the whole save block (including the inventory at save+0x2AF0), so the game starts with an empty bag and every starting item comes from a `give_item` in the opening scripts (`data/item_gifts.txt`).

## Effect records

`data/item_effects.txt` (`tools/item_effect_data.py`) lists the per-category effect tables (953 records in total,
one per item). Item word 6 is the index into the table of its category (`0x020ACC0C` builds the pointers):

| cat | kind | table | record | count |
|---|---|---|---|---|
| 0 | consumables | `0x02124478` | 10 bytes (5 words) | 24 |
| 1 | weapons | `0x02126BE8` | 34 bytes (17 words) | 132 |
| 2 | armor / accessories | `0x02125928` | 34 bytes | 70 |
| 3 | farm goods | `0x02125400` | 22 bytes (11 words) | 60 |
| 4 | digimon items | `0x0212500C` | 4 bytes | 253 |
| 5 | digimon links | `0x02124C18` | 4 bytes | 253 |
| 6 | key items | `0x021246C4` | 4 bytes | 161 |

(An earlier version of this file had the table addresses shifted by one category; the counts and the boot code
at `0x020ACC4C` confirm the mapping above.)

Consumables (cat 0), read by the overlay 2 accessors `0x0223EE1C`-`0x0223EEE8` and the item-use code at
`0x02257F2C`:

| word | offset | meaning |
|---|---|---|
| 0 | +0 | low byte read by `0x0223EE98` (class 0-4); high byte 1-3, unknown |
| 1 | +2 | effect/animation id passed to the battle command queue (`0x0223EEE8`) |
| 2 | +4 | effect kind (`0x0223EE84`): 1 = restore HP, 2 = restore MP, 9 = special (revive-like), 3-8 stat boosts, 10-11 EXP; the item-use code branches on 1, 2 and 9 |
| 3 | +6 | bit 0 = value is a percentage of the maximum (`0x0223EEAC`), bits 1-15 = amount / 2 (`0x0223EECC`). `EXP8000` has 0x3E80 and gives 8000 |
| 4 | +8 | target mask, same layout as skill flags: bits 11-15 are a 5-bit mask (`0x0223EE1C`); 0x2100 = one target, 0xF910 = all |

Weapons and armor (cat 1/2): the words after the first two are stat bonuses. Word 2 is attack on weapons
(Novice Dagger 20, Master Dagger 250) and word 3 is defense on guards (Novice Guard 20, Master Guard 250); word 1
is 0x01FF (none) or a skill id (0x0123 on One-Shot Claws). The remaining words hold extra bonuses (words 4, 5, 7,
9, 10, 12) that are not labelled yet.

Farm goods (cat 3): words 0-1 are small ids, word 2 looks like a pair of bytes (0x41, 0x64), 4-8 are numeric
(growth/size/capacity) and 10 is an id (0x1F41...). Not decoded.

Cat 4 words: 0 is 0/1 and 1 is 0xFFFF or a text id (0x0B30..). Cat 5 word 0 is the item id of the matching cat 4
item (cat 5 item 539 + i points at item 286 + i). Cat 6 word 0 is a message id (0x09EC = 2540...).

An earlier note guessed this was the skill table; the skill table is `docs/skills.md`.

## Instant-use items and starting inventory (traced)
There is no starting-inventory table; new-game init is `0x020ACD34` (inventory container init, then return at
`0x020ACE4C`).  Item records are 8 u16: category (0x0300 | cat), sub-type, name msg, desc msg, price u32, effect
index, 0.  Cat-0 effect 18 (Gate Disk) is kind 10 and is used straight from the field menu by `0x020D4704`.
Names are MESPAK00 entry 0 (msg id = index); descriptions are MESPAK04, page `id // 50`, string `id % 50`.

### Key Items screen
Category 6 items are not stored in the bag: ownership is the event flag in word 0 of their effect record
(`0x021246C4` + 4 * index); `inventory_add_item` (`0x020AD428`) sets/clears it.  The Key Items screen has its own
list draw (`0x020D175C`) and per-frame handler (`0x020D1688`, update entry `0x020D161C`; `0x020D5424` is a near-identical sibling screen that is not the Key Items list), which only reacts to B.
The highlighted item id is the s16 at `[[ctx+0x8c]+0x218]`, the same slot the Items screen uses.
