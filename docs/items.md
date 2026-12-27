# Item table

953 records of 0x10 bytes at ARM9 `0x021559B0`, read through the getter at `0x020AC8E4`. The index is the item id
used by drop rows (`docs/encounters.md`), shops and scripts. `data/items.txt` (`tools/item_data.py export`) lists
every record with its name and named fields (`docs/data_tables.md`); `make build` applies edits.

| word | offset | meaning (field in `data/items.txt`) |
|---|---|---|
| 0 | +0 | `category`: low byte = category 0-6 (picks one of seven effect tables, see below); high byte 0x03 (`unk_01`) |
| 1 | +2 | `unk_02`: sub-type / rank 0-6 (inferred) |
| 2 | +4 | `name_msg`: name message id (read by `0x0223EDBC`) |
| 3 | +6 | `description_msg`: description message id |
| 4-5 | +8 | `price`: u32 (`0x020908BC`..), used as is when buying and halved when selling. Prices above 65535 are not boot-tested |
| 6 | +0xC | `effect`: index into the category's effect table; `0x020ACC0C` turns it into a pointer at boot (a pointer in RAM, an index in the ROM) |
| 7 | +0xE | `unk_0E`: always 0 |

### Categories

| Category | Word in `data/items.txt` | |
|---|---|---|
| 0 | `consumable` | |
| 1 | `weapon` | equipping a bought Novice Dagger works |
| 2 | `guard` | armor and accessories |
| 3 | `farm_goods` | Scales and other goods for the islands |
| 4 | `digiplate` | the plate collection, one per Digimon (253), including the evolution-tree and warp plates |
| 5 | `digiplate_link` | points back to a category 4 plate |
| 6 | `key_item` | |

* The buy screen's section titles follow the shop's list slot, not the category. The sell screen sorts by category.
* The bag holds at most 99 of an item (boot-tested: the buy entry greys out).

### DigiPlates in shops do not work
Script op 121 gives category 4 items through `0x020AD52C`, which raises the stored count to the given value instead of adding, so a plate
cannot stack. Only plates added this way appear on the DigiPlate screen. The shop adds items the plain way: boot-tested, buying plate 286 took
the money and the plate never appeared. Keep categories 4 and 5 out of shop lists.

## Shops

`data/shops.txt` (`tools/shop_data.py`) holds 12 shops (5 bytes each at `0x0226137E` in overlay 0: four list numbers and a type) and 18 lists of
item ids (pointers at `0x022613BC`). The shop id is the operand of `shop_open_120`; 0 is the Item Shop of scripts 6 and 9. Lists
can get shorter or longer, and there can be new shops and lists, see [adding_content](adding_content.md).

The type selects the screen and which list slots it reads (boot-tested):

| Type | Screen | List slots |
|---|---|---|
| 0 | item shop: Buy Items, Sell | 0 (consumables) and 1 (equipment) |
| 1 | island shop: Buy Goods, Buy Island, Renovate Island, Sell Items | 2, which must hold island goods (items 226-277) |
| 2 | tool shop: Buy Tools, Sell Items | 3; every item can be owned only once (see lists 5 and 17) |

Change a shop's type and its lists together. A type 1 shop **freezes** on Buy Goods when slot 2 is empty or holds other items. A type 2 shop
with normal items shows them, but says "you already own the tool". In the shop code (`0x02250110`), slots 0 to 3 are menu states 3, 2, 8 and 9
(inferred).

## Quest rewards

`data/quests.txt` (`tools/quest_data.py`) holds the 52 records (0x108 bytes) of `SUBQUEST.PAK`. Script op 172 (`0x020A2A18`) hands out the
reward when a quest is turned in.

| Offset | |
|---|---|
| +0x1C, +0x1E, +0x20 | three item ids (s16, -1 = none) |
| +0x22, +0x24, +0x26 | their counts |
| +0x28 | Bits (u32) |
| +0x2C | Tamer Points (u32, 1500-2500; `quest_give_rewards` `0x020D627C` passes it to `tamer_points_add`). `reward2` in the file |

The other bytes are kept.

## Items from scripts, and the starting items

Script op 121 `give_item` (`0x020A1E0C`: item, count) hands out an item and shows the "Obtained" window. Category 4 goes through `0x020AD52C`,
everything else through `inventory_add_item` (`0x020AD428`). `data/item_gifts.txt` (`tools/item_gifts.py`) lists the 596 places with a fixed item; the
rest use script variables. Most are in scripts 4 and 5, which look like rooms for testing.

There is no table of starting items: a new game (`0x020ACD34`) clears the whole save, including the bag at save+0x2AF0, and the opening
scripts give the first items.

## Effect records

`data/item_effects.txt` (`tools/item_effect_data.py`, format: `docs/data_tables.md`) lists the per-category effect tables (953 records in total,
one per item). The `effect` field of an item is the index into the table of its category (`0x020ACC0C` builds the pointers):

| cat | kind | table | record | count |
|---|---|---|---|---|
| 0 | consumables | `0x02124478` | 10 bytes (5 words) | 24 |
| 1 | weapons | `0x02126BE8` | 34 bytes (17 words) | 132 |
| 2 | armor / accessories | `0x02125928` | 34 bytes | 70 |
| 3 | farm goods | `0x02125400` | 22 bytes (11 words) | 60 |
| 4 | digimon items | `0x0212500C` | 4 bytes | 253 |
| 5 | digimon links | `0x02124C18` | 4 bytes | 253 |
| 6 | key items | `0x021246C4` | 4 bytes | 161 |

Consumables (cat 0), read by the overlay 2 accessors `0x0223EE1C`-`0x0223EEE8` and the item-use code at
`0x02257F2C`:

| word | offset | field | meaning |
|---|---|---|---|
| 0 | +0 | `unk_00`, `unk_01` | low byte read by `0x0223EE98` (class 0-4); high byte 1-3, unknown |
| 1 | +2 | `use_skill` | id passed to the battle command queue (`0x0223EEE8`). It is a skill id: the numbers match skills with fitting names (Bandage: HP Disk, Ether: MP Disk) |
| 2 | +4 | `kind` | effect kind (`0x0223EE84`): 1 restore HP, 2 restore MP, 3-6 cure confusion, paralysis, poison, sleep, 7 cure all, 8 full restore, 9 revive, 10 Gate Disk, 11 EXP; the item-use code branches on 1, 2 and 9. The others come from the item descriptions |
| 3 | +6 | `amount` | bit 0 = percentage of the maximum (`0x0223EEAC`), bits 1-15 = amount (`0x0223EECC`). Written `300` or `50%` in `data/item_effects.txt` |
| 4 | +8 | `target_flags` | target mask, same layout as skill flags: bits 11-15 are a 5-bit mask (`0x0223EE1C`); 0x2100 = one target, 0xF910 = all |

Boot-tested:
* `kind`: an Ether with kind 1 healed 300 HP; a Medicine with kind 2 restored 500 MP.
* `amount`: `100%` healed fully.
* `target_flags`: the number of bits set in 11-15 is the number of Digimon it reaches, shown as Range in the shop: `0x2100` = 1, `0x3100` = 2,
  `0x7100` = 3, `0xF800` and `0xF910` = 5. It is always your own party; no value tested reached enemies.
* The description is a fixed text in `text/MESPAK04.tsv`. Change it too when you change what an item does.

Weapons and armor (cat 1/2): word 0 is the `type` (0 dagger to 10 ring, named after the items that use it). Word 1 is
`families`, a bit mask of the species families that can equip the item: `0x020C7540` tests it against
`1 << family` of the Digimon (0x01FF = all).

The other words are stat bonuses. They were matched against the item descriptions, which agree on 200 of the 202
records (the exceptions look like mistakes in the game: Gradalpha gives 360 attack, not 370, and Ring Shield gives
attack, not defense):

| word | bonus | word | bonus |
|---|---|---|---|
| 2 | attack | 10 | Bit bonus % |
| 3 | defense | 11 | EXP bonus % |
| 4 | speed | 12 | poison resist, 10 = 1% |
| 5 | accuracy % | 13 | confusion resist, 10 = 1% |
| 6 | evasion % | 14 | death resist, 10 = 1% |
| 7 | critical % | 15 | paralysis resist, 10 = 1% |
| 8 | escape chance % | 16 | sleep resist, 10 = 1% |
| 9 | damage bonus % | | |

Farm goods (cat 3):

| offset | field | meaning |
|---|---|---|
| +8 | `effect` | what it raises: 1 max HP, 2 max MP, 3 attack, 4 defense, 5 speed, 6-14 EXP (one per family), 15 friendship (from the descriptions). 16 is used by the "Discovery" goods, 17 by weapon shops and 18 by armor shops |
| +0xA | `amount` | the amount in the description |
| +0xC | `family_amount` | on EXP goods, the amount for the favoured family. The small ones hold 25 where the text says 24. Also set on the stat goods, where its use is unconfirmed |
| +0xE | `limit` | -1 on EXP goods; otherwise 400/700/999 for stats, 3000/6000/9999 for HP and MP, 100 for friendship. Probably the stat value above which it stops working (inferred) |

The other fields are not decoded.

Cat 4: `unk_00` is 0/1 and `unk_02` is 0xFFFF or an id (0x0B30..). Cat 5: `plate_item` is the item id of the matching
cat 4 item (cat 5 item 539 + i points at item 286 + i). Cat 6: `event_flag` is the flag that records owning the item
(see "Key Items screen" below).

## Using items in the field
The field menu (`0x020D4130`) calls `0x020D46A0` when an item is used. Effect kind 10 (Gate Disk) is used at once through `0x020D4704`, which takes the
item and sets event flag 0x77. All other kinds go to the screen where you select a Digimon.

### Key Items screen
Category 6 items are not stored in the bag: ownership is the event flag in word 0 of their effect record
(`0x021246C4` + 4 * index); `inventory_add_item` (`0x020AD428`) sets/clears it.  The Key Items screen has its own
list draw (`0x020D175C`) and per-frame handler (`0x020D1688`, update entry `0x020D161C`; `0x020D5424` is a near-identical sibling screen that is not the Key Items list), which only reacts to B.
The highlighted item id is the s16 at `[[ctx+0x8c]+0x218]`, the same slot the Items screen uses.
