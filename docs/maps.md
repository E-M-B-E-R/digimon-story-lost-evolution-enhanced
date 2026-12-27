# Maps

## What a map is made of

| Part | Where to edit it | In the ROM |
|---|---|---|
| The pictures | `graphics/maps/` (`docs/graphics.md`) | `MAP_NSCR`, `MAP_NCGR`, `MAP_NCLR` |
| Where nobody can walk | `graphics/walls/` | `MAP_COLL` |
| Scenery objects, moving colours, which pictures and walls belong together | `data/maps.txt` | `MAP_INFO`, ARM9 `0x02121F64` |
| Exits, places where something happens, where characters stand | the end of `data/scripts/NNNN.s` | end of the script file |
| Which characters stand there and what happens | the code in `data/scripts/NNNN.s` | the script file |

A place is run by one script. The comments in `data/maps.txt` give the script of every map, and `;= "..."` comments behind
`warp_70` give the place it leads to.

`make maps` builds your ROM and draws every place (255) to `build/maps/NNNN_place_mapID.png` (`NNNN` = script), so you can check
an edit without playing. `make maps SCRIPT="44 60"` draws only those. The pictures are twice the size of the map: a spot at
200,100 in the picture is 100,50 in the files.

* red: walls; yellow crosses: points; white crosses: positions of scenery objects
* outlined areas: blue when stepping in does something, green when pressing A does, grey for the rest

Characters are not drawn, because the script decides during play who is there.

## Walls
`make graphics` writes them to `extracted/graphics/walls/`: black is blocked, white is free, one pixel per pixel of the map.
Put the edited copy in `graphics/walls/`. The name must start with the same number. Transparent counts as white; other colours
stop the build. The outside of the map is always blocked. Several maps can share the same walls (`data/maps.txt`).

Format: u32 width, height, width, size in bytes, then one bit per pixel in u32 words, leftmost pixel in the highest bit,
1 = blocked. Read by `0x020A8ACC`. Characters and scenery with a solid base set their own bits in a copy of it while the map runs.

## Points and areas
The last part of a script source lists positions in pixels, counted from the top left corner of the map:

    .data
    .points  ; id, x, y
        .point 400, 416, 208
        .point 1, 192, 384
    .areas  ; id, then the x, y of 4 corners, clockwise
        .area 1,  176, 408,  160, 416,  128, 400,  144, 392

Entries can be changed, added and removed. An id only has a meaning inside its own script.

| Operation | Uses |
|---|---|
| `warp_70 script, point, 0` | leaves for another script; the player appears at that point of the *other* script |
| `player_place_54 direction, point, 0` | where the player stands when no warp gave a point (after a warp, the warp's point is used) |
| `actor_spawn_53 point, talk code, slot, character, direction, flags, 7, 2, 0, dx, dy` | puts a character at a point, moved by dx, dy |
| `actor_place_77 slot, ?, point, speed, 0` | makes a character walk to a point |
| `area_trigger_52 area, code, when, 0` | runs code when the player is in an area. `when`: 0 every frame, 1 stepping in, 2 stepping out, 3 pressing A |
| `map_load_50 0, row, 0, 0` | shows a `map` record of `data/maps.txt` |

* A map holds at most 18 triggers at a time; the game ignores more.
* The corners of an area must go clockwise around a shape without dents, because the game's test (`0x02079EE4`) fails otherwise.
  The build checks this.
* The build warns when a script you edited uses a point or area that is not in its list, or when a warp leads to a point
  that the other script does not have. The original scripts contain shared code with such ids that is never run (points 200-202, 900 and
  901); there is no warning for those.
* When an id is listed twice, the game uses the first.
* Script 0009 has no room left: change its entries, but do not add any (`docs/script_vm.md`).

A save made in a place keeps its characters, areas and scenery objects as they were. After loading it with an edited ROM, leave the
place and come back to see changes to those. Walls and pictures change at once.

An exit is an area, the point next to it where people arrive, and code. From script 0060:

    area_trigger_52        0, L019C, 1, 0
    ...
    L019C:
        set_handler_55         L01A8
        exit_0
    L01A8:
        call_6                 L0444          ; fade out
        map_unload_51          0
        warp_70                0x26, 2, 0

Format: the header word at +8 gives the offset of the points (3 s16 each, ended by -1), the word at +12 that of the areas (9 s16
each, ended by -1). Lookups: `0x0209E4EC` (points), `0x0209E560` (areas). Forks that still have this part as `.word` lines still
build; `make convert` rewrites them.

Warps go through the table at `0x0215960C` (s16 pairs map id, script), and `STAGE_DATA` gives the place name and the wild
encounters of the map id (`docs/encounters.md`). Its second number should be the row in `map_load_50`; it is in all scripts but
0002 and 0003.

## data/maps.txt

    map 44
        objects  28
        walls    27
        ground   52 51 27
        upper    53 52 27

`ground` and `upper` are the numbers of a screen, a tile set and a palette. The screen number is the number of the picture in
`graphics/maps/`. Ground, upper picture and walls must have the same size, and ground and
upper picture the same palette number, or the game freezes when it loads the map (`0x020AA848`); the build checks both.
New rows, `objects` records and pictures can be added, see [adding_content](adding_content.md).

    objects 30
        characters  over
        object      857  272 164  0  front map
        cycle       loop 0  8 10  12 1

* `characters`: whether characters are drawn `over` or `under` the upper picture.
* `object`: number of the sprite (`extracted/graphics/sprites/`), x, y, which animation of the sprite to play, depth against
  characters and other objects (`front`, `normal`, `back`), and `over` or `under` the upper picture (`map` = like `characters`).
  At most 16 per record.
* `cycle`: moving colours, such as water. The colours first to last of a group of 16 move by some places every few frames,
  either round and round (`loop`) or back and forth (`swing`). Settings: group, first, last, frames per step, places per step.
  At most 8 per record.
* `unused`: values the game was not seen reading.

An `objects` record in the file lists all of its objects and cycles, so deleting a line removes one. Everything else you delete
keeps the original value.

`MAP_INFO` format: `"IPAM"`, u32 1, u8 unused, u8 characters, s16 unused, s16 x and y (stored, no use found), u32 number and offset of
the cycles, u32 number and offset of the objects. Cycle, 16 bytes: s8 kind, group, first, last, s16 frames, s16 0, s8 places.
Object, 16 bytes: u32 sprite id, s16 x, y, animation, s8 depth, s8 upper, u32 0. Sprite ids are translated by the table at
`0x0211E904` (u32 per sprite, searched by `0x02083D60`). Read by `0x020A6D34` (objects) and `0x020A9BA8` (cycles).
