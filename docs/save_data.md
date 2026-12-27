# Save data

Found in the code that starts a new game (`new_game_init`, `0x020ACD34`) and saves it. The layout, digest and checksum were also checked
on two real save files.

## The file

The save chip holds 64 KB: two copies of 0x8000 bytes with the same contents, at 0 and 0x8000.

| Offset in a copy | |
|---|---|
| +0x00 | MD5 of the 0x8000 bytes, calculated while these 16 bytes are 0 |
| +0x10 | the text `DM3_000` and a 0 |
| +0x18 | u32, one higher with every copy written. The higher one is the newer |
| +0x1C | 0 |
| +0x20 | the save data, 0x407C bytes; the rest is 0 |

A program that changes a save has to write the checksum at +0x4078 of the save data first and the MD5 after it.

## The save data

In memory it is at the address in `0x02159540` (`save_data_get`, `0x020AD11C`). Offsets are from its start; in a save
file add 0x20.

| Offset | Size | |
|---|---|---|
| +0x0000 | u32 | 10007 |
| +0x0004 | u16 | 0 or 1, meaning unknown |
| +0x000C | u32 | number of saves, at most 9999999 |
| +0x0010 | u32 | play time in frames |
| +0x0014 | u64 | clock at the last save, in seconds |
| +0x001C | u64 | clock when the game was started |
| +0x0024 | u32 | number of the copy the save was read from, plus 1 |
| +0x00A8 | 0x304 | wireless and Wi-Fi data |
| +0x03AC | 0xB4 | player and party, see below |
| +0x0460 | 376 x 8 | gallery, one entry per species |
| +0x1020 | 54 x 8 | DigiEgg gallery |
| +0x11D0 | 0x3AC | Farm Islands: number of islands, then up to four of 0xD0 bytes from +0x11D4 |
| +0x157C | 8 x 8 | uids of eight more Digimon that are neither in the party nor on an island (probably the DigiBank) |
| +0x15BC | 0x274 | [event flags](flags.md): flag n is bit `n & 7` of byte `n >> 3` |
| +0x1830 | 40 x 0x78 | the player's Digimon ([record](digimon_data.md)); uid 0 is an empty place |
| +0x2AF0 | 0x41C | bag |
| +0x2F0C | 0x1164 | the map: characters, areas and scenery objects as they were |
| +0x4070 | u64 | the next Digimon uid |
| +0x4078 | u32 | checksum: exclusive or of the 32-bit words of 0x7FE0 bytes, calculated while this word is -1 |

Because the map is saved too, an old save shows the old version of the place it was made in.

There is no room between the parts from +0x3AC on. The part from +0x28 to +0xA7 is not used by any code that was found, but that is not tested.

### Player and party

| Offset | |
|---|---|
| +0x3AC | u32, made from the hardware address and the time in a new game; part of the uid of the player's Digimon |
| +0x3B4 | player's name, 18 bytes, Shift JIS |
| +0x3C8 | eight uids (u64): places 0 to 7 of the party, 0 is empty |
| +0x408 | s16, world shown last |
| +0x40A | s16, area chosen last (inferred) |
| +0x40C, +0x410 | map id (s32 and s16) |
| +0x414 | Bits |
| +0x418 | Tamer Points |
| +0x41E | s16, Leftover Plates handed in |
| +0x430, +0x432, +0x434 | u16, three counters of at most 999, meaning unknown |

### Gallery

The second word of an entry holds four values, read by `dex_get_field` (`0x020B2EE8`):

| Bits | |
|---|---|
| 0 to 9 | how often it was met in battle, at most 999 (inferred) |
| 10 to 19 | how often it was defeated, at most 999 (inferred) |
| 20 to 29 | scan data in percent, at most 255 |
| 30 | the player has had it |

### Bag

The bag has no list of items but one byte per item. In it, bit 0 marks a new item and bits 1 to 7 are the amount. Items 0 to 538, the consumables,
equipment, goods and DigiPlates, use the byte with their item number. The fragments of a plate (from item 539 on) are plain amounts from
+0x318, with their sum at +0x418. Key Items are [flags](flags.md).
