# Game data formats

Data files live under `extracted/data/` (from `make extract`). `make pak` unpacks the
PAK archives to `extracted/pak/<name>/NNNN.<ext>` (git-ignored).

## PAK container ("2.01")
```
0x00  u32  entry_count
0x04  char "2.01"
0x08  8 bytes padding
0x10  entry_count x { u32 offset, u32 size, u32 stored_size, u32 flags }
```
- `flags & 0x80000000`: entry is stored raw (`size == stored_size`).
- Otherwise `size` is the decompressed size and the data at `offset` is
  `u32 (stored_size - 4)` followed by an LZSS stream: 4096-byte zero-filled ring buffer,
  write position starts at `0xFEE`, flag bytes LSB first, bit 1 = literal, bit 0 = 2-byte
  reference `pos_lo, (pos_hi << 4) | (len - 3)`.
- `tools/pak.py` decodes all 20 archives with every decompressed size matching the table.

## Archives
| File | Entries | Contents |
|------|--------:|----------|
| `SPR_NCLR/NCGR/NCER/NANR.PAK` | 3025 each | Sprite palettes, tiles, cell layouts, animations (standard NCLR/NCGR/NCER/NANR) |
| `SPR_NCBR.PAK` | 63 | Sprite character banks |
| `BG_NCLR/NCGR/NSCR.PAK` | 167/214/241 | Background palettes, tiles, screens |
| `MAP_NCLR/NCGR/NSCR.PAK` | 193/310/349 | Map palettes, tiles, screens |
| `MAP_COLL.PAK` | 212 | Walls, one bit per pixel, see `maps.md` |
| `MAP_INFO.PAK` | 213 | Scenery objects and moving colours, magic `IPAM` ("MAPI"), see `maps.md` |
| `SCRIPT_DATA_ROM.PAK` | 351 | Event scripts, magic `daeh` ("head") |
| `STAGE_DATA.PAK` | 115 | Map records, drop rows and per-stage wild encounter tables, see `encounters.md` |
| `BPLAYER.BIN` | 506 | Battle arena layouts (inferred): u32 count, 7 zero words, then count (x,y) u32 pairs; not tamer teams; no code reference found |
| `BTLEFFPK.PAK` | 224 | Battle effects; entries are `FRMD` blocks or `NARC` archives |
| `P2D_DATA.PAK` | 749 | DigiPlate pictures, see `graphics.md` |
| `FONT_NFTR.PAK` | 8 | Fonts (NFTR) |
| `SUBQUEST.PAK` | 1 | Sub-quest table (u32 values, `0xFFFF` padding) |
| `MSG/MESPAK00-05.PAK` | 1-45 | Text (see `text_system.md`, source in `text/`) |

Files not using the PAK container: `BPDATA.BIN`, `BTLEFF.BIN` (u32 tables), `dwc/utility.bin`
(WFC overlay), `sound_data.sdat` (standard SDAT, see `sound.md`) and `NCG_MOVIE/MV000x.bin` (movies).

## Entry headers
- `SCRIPT_DATA_ROM` entry: `"daeh"`, then u32s `header_size, code_end, file_size`, `10000`,
  `1001`, `6`, `7`, and a count; the body is bytecode with embedded message ids.
