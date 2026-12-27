# Graphics

## Files
`make graphics` writes every sprite, plate picture, background, map and wall mask (`docs/maps.md`) to `extracted/graphics/` in a few seconds:

    sprites/1061_agumon_battle.png   the picture
    sprites/1061_agumon_battle.pal   its colours (JASC-PAL text, one `red green blue` line per palette number)
    maps/0044_chip_forest_map2061_ground.png
    index.txt                        pictures per sprite, size of one picture, pictures per row, number of colours,
                                     8x8 blocks used

Sprites in the species table carry the Digimon's name and `field`, `face`, `battle`, `small` or `plate_outline`.
Maps carry the place name and id of the first map that shows them (`data/encounters.txt`) and their layer: `ground`, or
`upper` for what is drawn over the ground (`data/maps.txt` says whether characters go over or under it). The rest have only their number.

`make` applies the files in `graphics/sprites/`, `graphics/plates/`, `graphics/backgrounds/` and
`graphics/maps/`. The name must start with the 4-digit number of
the original; the rest is free. Only pixels and colours that differ from the original are written, so an unedited copy
changes nothing. Both files are optional.

* **Size:** a sprite with several pictures is a sheet of equal boxes, numbered from 0, left to right and top to bottom.
  The size of the PNG must stay the same.
* **Area:** a sprite is made of rectangular pieces, and pixels outside them do not exist in the game. The build names
  the first pixel drawn outside. `python3 tools/graphics.py area sprites 497 area.png` shows the area in white.
* **Transparency:** every pixel is either transparent or solid (alpha below 128 counts as transparent).
* **Colours in the PNG** must come from the picture's palette. They are compared as 15-bit colours, so small rounding by
  an editor does no harm, and full-colour PNGs work as well as palette ones. The build names colours that do not fit and
  the nearest one that does.
* **Other colours:** edit the `.pal`, or change the palette inside a palette PNG without touching its pixels. With an
  edited `.pal`, the PNG may use the new colours or the old ones.
* **Colour groups:** 16 sprites have several groups of 16 colours; each piece uses one group.
* **Shared pixels:** pictures of a sprite may use the same stored pixels. The build prints a warning when an edit also
  shows in other pictures, and stops when two such places were drawn differently.
* **Rotation:** pieces that the animation rotates are shown as stored, not rotated.

Backgrounds and maps are built from 8x8 blocks, which adds these rules:

* **Different blocks:** the number of different blocks is limited; `index.txt` shows how many are used and how many
  there is room for. Repeated and mirrored blocks count once. The build stops if an edit needs more. The room cannot
  grow: the game keeps other graphics right behind it (with longer tile files, the buttons of the Items menu
  disappeared).
* **Colour groups:** one block can use only one group of 16 colours. A block may change to another group.
* **Shared files:** some pictures share tiles or a palette. Drawing in one never changes another. Changing a colour
  does, and the build names the others. It stops when two pictures give a shared colour different values.
* **Unused blocks:** an edited background may take blocks that the original leaves unused. The build warns, because the
  game might draw something of its own there.
* **Maps:** only the picture changes. Walls, exits and events stay where they are.

Pixels hidden behind another piece keep their value. An archive that no longer fits its old place moves to the end of the
ROM, which then grows by the size of that archive.

# Formats

All archives use the PAK container (`docs/data_formats.md`). Colours are 15-bit (5 bits each of red, green, blue).
Colour 0 is transparent, except in the lowest background layer.

## Sprites (3,025)
Entry `i` of `SPR_NCLR` (palette), `SPR_NCGR` (tiles), `SPR_NCER` (cells) and `SPR_NANR` (animation) make sprite `i`.
They hold characters, battle poses, portraits, icons, buttons and DigiPlates.

* A cell is one picture, built from rectangular pieces of 8x8 to 64x64 pixels. There are 17,576 cells.
* Tile numbers count units of 128 bytes (the mapping in the tile file; the `CEBK` header of 14 sprites has another
  value, which is not used). Pixels are 4 or 8 bits.
* 335 plate outlines have two palettes of 256 colours; the palette number of the pieces selects one.
* 1,542 sprites keep a separate block of tiles for each cell. The table is in `CEBK` at the offset in the header's
  fourth word: `u32 largest block, u32 table offset`, then `u32 offset, u32 size` per cell. Tile numbers count from
  the start of the block.
* Pieces may overlap or be used more than once. In a sample of 303 sprites, 98.8% of the pixels are visible in some
  cell, 1.1% are always covered by another piece and 0.1% are unused.
* `SPR_NCBR` (63 entries) holds a second copy of the tiles of some sprites, each piece stored row by row instead of tile
  by tile. The s16 table at ARM9 `0x0211D160` gives the entry for each sprite, or -1. The loader (`0x02083D24`) takes a
  flag that selects this copy. 61 copies hold the same picture as the tiles; 1022 and 2508 differ in part. The build
  writes edits to both.
* The first six s16 of a species text record (`0x02129FC8`, 0x14 bytes, `tools/species_table.py`) are sprite numbers:
  field, unused (-1), face, battle, small, plate outline.

## Backgrounds (241)
Table at ARM9 `0x02151BF4`, three u32 per background id: entries of `BG_NSCR` (screen), `BG_NCGR` (tiles) and `BG_NCLR`
(palette). Read by `0x02087E08`; the loader is `0x02088220`.

## Maps (262)
Table at ARM9 `0x02121F68`, 16 bytes per map: six s16 with the `MAP_NSCR`, `MAP_NCGR` and `MAP_NCLR`
entries of the ground, then those of the upper layer (-1 = none). Each row starts 4 bytes earlier, with the objects and walls of
the map (`docs/maps.md`). Read by
`0x020AA848`. The map records in `STAGE_DATA` give the row for each map (second number) and its place name (sixth number,
page 3 of `MESPAK01`).

## Screens
A screen entry is `tile (10 bits), flip x, flip y, palette (4 bits)`. Screens wider or taller than 256 pixels are stored
as 256x256 blocks, left to right, then top to bottom. The `PCMP` part of a palette file says which palette slots its
colours go to. All backgrounds and maps decode without missing tiles, except background 0, which looks like a broken
leftover.

212 of the 214 background tile sets belong to a single background.

## Plate pictures (749)
`P2D_DATA` entries are `NARC` archives of three files: a 32-byte `BFTN` header, 8-bit pixels (256 wide, 128 high; three
entries are 256 high) and a palette. They hold DigiPlate artwork and the hexagon pieces used for repairing. Colour 0 is
transparent. Which plate item uses which picture is not known.

## Not exported
Fonts (`FONT_NFTR`), battle effects (`BTLEFFPK`, 224 `FRMD` files) and movies.
