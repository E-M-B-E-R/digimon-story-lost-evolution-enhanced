#!/usr/bin/env python3
"""Export sprites, plates, backgrounds and maps to PNG, and put edited PNGs into the ROM (formats: docs/graphics.md).

    graphics.py export [extracted] [outdir] [--png kind number ...]   (`make graphics`: everything)
    graphics.py area <kind> <number> <out.png>   the drawable area of a picture, in white

Kinds: sprites, plates, backgrounds, maps, walls.  The build applies graphics/<kind>/NNNN*.png (pixels) and NNNN*.pal (colours).
Only pixels and colours that differ from the original are written.  Walls are black (blocked) and white PNGs without colours to edit.
"""
import math
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import png  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FOLDER = os.path.join(ROOT, "graphics")
KINDS = {"sprites": 3025, "plates": 749, "backgrounds": 241, "maps": 349, "walls": 212}
BITMAP_TABLE = 0x0211D160       # s16 per sprite: its entry in SPR_NCBR, a second copy of the tiles, or -1
BACKGROUND_TABLE = 0x02151BF4   # 3 u32 per background: screen, tiles, palette
MAP_TABLE, MAPS = 0x02121F68, 262   # 8 s16 per map: screen, tiles, palette of the ground, the same of the upper layer
                                    # (each row really starts 4 bytes earlier, see map_data.py)
TILE_UNIT = 128                 # bytes per step of a piece's tile number
SIZES = (((8, 8), (16, 16), (32, 32), (64, 64)), ((16, 8), (32, 8), (32, 16), (64, 32)),
         ((8, 16), (8, 32), (16, 32), (32, 64)))
CLEAR = -1                      # colour code of a transparent pixel; other codes are 15-bit colours
LOW, HIGH = bytes(b & 15 for b in range(256)), bytes(b >> 4 for b in range(256))


class GraphicsError(Exception):
    pass


# --- file formats ------------------------------------------------------------
def sections(d):
    """{name: offset} of the parts of a Nitro file."""
    o, n = struct.unpack_from("<HH", d, 12)
    out = {}
    for _ in range(n):
        if o + 8 > len(d):
            break
        out[bytes(d[o:o + 4])] = o
        o += struct.unpack_from("<I", d, o + 4)[0]
    return out


def tile_data(d):
    """(bits per pixel, offset, size) of the pixels of a tile file."""
    o = sections(d)[b"RAHC"] + 8
    fmt, size, off = struct.unpack_from("<I", d, o + 4)[0], *struct.unpack_from("<II", d, o + 16)
    return 4 if fmt == 3 else 8, o + off, size


def rgb(c):
    return tuple(v << 3 | v >> 2 for v in (c & 31, c >> 5 & 31, c >> 10 & 31))


def code(c):
    """15-bit colour nearest to (r, g, b)."""
    r, g, b = (int(v * 31 / 255 + 0.5) for v in c[:3])
    return r | g << 5 | b << 10


def css(c):
    return "#%02x%02x%02x" % rgb(c)


class Picture:
    """What export and import share: a sheet of palette numbers and the stored pixels behind each spot of it.

    w, h, sheet      the picture; one palette number per pixel
    palette          15-bit colours; `where[i]` is the byte offset of colour i in the palette file (None: not stored)
    group            colours per palette group: a stored pixel can only use the colours of its own group,
                     and colour 0 of every group is transparent
    """

    def read_palette(self, pak, i, d, used, bank=0):
        s = sections(d)
        o = s[b"TTLP"] + 8
        size, off = struct.unpack_from("<II", d, o + 8)
        at, slots = o + off, None
        if b"PMCP" in s:                # which palette slots the stored groups go to
            q = s[b"PMCP"] + 8
            count, start = struct.unpack_from("<H", d, q)[0], struct.unpack_from("<I", d, q + 4)[0]
            slots = struct.unpack_from("<%dH" % count, d, q + start)
        if self.bpp == 8:
            self.group = 256
            self.where = [at + 512 * bank + 2 * i for i in range(256)]
        else:
            self.group = 16
            place = {slot: at + 32 * k for k, slot in enumerate(slots or range(size // 32))}
            top = max([*used, *place]) + 1
            self.where = [place[i >> 4] + 2 * (i & 15) if i >> 4 in place else None for i in range(16 * top)]
        self.palette = [0 if w is None else struct.unpack_from("<H", d, w)[0] for w in self.where]
        self.palette_file = pak, i

    def solve(self, palette, img):
        return solve(self, palette, img)


class Plate(Picture):
    kind, cells, columns = "plates", 1, 1

    def __init__(self, get, n):
        d = get("P2D_DATA", n)
        s = sections(d)
        base = s[b"GMIF"] + 8
        parts = [struct.unpack_from("<II", d, s[b"BTAF"] + 12 + 8 * i) for i in range(3)]
        self.data_at, end = base + parts[1][0], base + parts[1][1]
        at, stop = base + parts[2][0], base + parts[2][1]
        self.w, self.h = 256, (end - self.data_at) // 256
        self.cw, self.ch = self.w, self.h
        self.sheet = bytearray(d[self.data_at:end])
        count = (stop - at) // 2
        self.palette = list(struct.unpack_from("<%dH" % count, d, at))
        self.where = [at + 2 * i for i in range(count)]
        self.group = count
        self.palette_file = "P2D_DATA", n
        self.n = n

    def covers(self, x, y):
        return [(y * 256 + x, 0, self.sheet[y * 256 + x])]

    def store(self, rom_entry, writes):
        d = rom_entry("P2D_DATA", self.n)
        for q, v in writes.items():
            d[self.data_at + q] = v

    def redraw(self, writes):
        out = bytearray(self.sheet)
        for q, v in writes.items():
            out[q] = v
        return out


class Sprite(Picture):
    kind = "sprites"

    def __init__(self, get, n):
        self.n, self.get = n, get
        tiles = get("SPR_NCGR", n)
        self.bpp, o, size = tile_data(tiles)
        self.raw = bytes(tiles[o:o + size])
        self._cells(get("SPR_NCER", n))
        self.read_palette("SPR_NCLR", n, get("SPR_NCLR", n), {p[7] for c in self.pieces for p in c}, self.bank)
        if self.bpp == 4:
            px = bytearray(2 * size)
            px[::2], px[1::2] = self.raw.translate(LOW), self.raw.translate(HIGH)
            self.px = bytes(px)
        else:
            self.px = self.raw
        x0 = min(p[0] for c in self.pieces for p in c)
        y0 = min(p[1] for c in self.pieces for p in c)
        self.cw = max(p[0] + p[2] for c in self.pieces for p in c) - x0
        self.ch = max(p[1] + p[3] for c in self.pieces for p in c) - y0
        self.origin = -x0, -y0
        self.cells = len(self.pieces)
        self.columns = max(1, min(self.cells, math.ceil(math.sqrt(self.cells * self.ch / self.cw))))
        self.w, self.h = self.cw * self.columns, self.ch * -(-self.cells // self.columns)
        self.sheet = self._draw(self.px)

    def _cells(self, d):
        o = sections(d)[b"KBEC"] + 8
        n, attr, off, _, part = struct.unpack_from("<HHIII", d, o)
        step = 16 if attr & 1 else 8
        oam = o + off + n * step
        blocks = [0] * n
        if part:                        # every cell has its own block of tiles
            first = o + part + struct.unpack_from("<I", d, o + part + 4)[0]
            blocks = [struct.unpack_from("<I", d, first + 8 * i)[0] for i in range(n)]
        self.pieces, self.bank = [], 0
        for i in range(n):
            count, _, p = struct.unpack_from("<HHI", d, o + off + i * step)
            cell = []
            for j in range(count):
                a, b, c = struct.unpack_from("<3H", d, oam + p + 6 * j)
                w, h = SIZES[a >> 14][b >> 14]
                x, y = (b & 511 ^ 256) - 256, (a & 255 ^ 128) - 128
                turned = a >> 8 & 1     # rotated by the animation: shown here as stored
                if turned and a >> 9 & 1:
                    x, y = x + w // 2, y + h // 2
                fx, fy = (0, 0) if turned else (b >> 12 & 1, b >> 13 & 1)
                start = (blocks[i] + (c & 1023) * TILE_UNIT) * 8 // self.bpp
                slot = c >> 12
                if self.bpp == 8:
                    self.bank, slot = slot, 0
                cell.append((x, y, w, h, fx, fy, start, slot))
            self.pieces.append(cell)

    def corner(self, cell):
        return cell % self.columns * self.cw + self.origin[0], cell // self.columns * self.ch + self.origin[1]

    def _draw(self, px):
        out, W = bytearray(self.w * self.h), self.w
        for i, cell in enumerate(self.pieces):
            cx, cy = self.corner(i)
            for x, y, w, h, fx, fy, start, slot in reversed(cell):
                recolor = bytes(v and v + 16 * slot & 255 for v in range(256)) if slot else None
                line = 8 * w            # one row of tiles
                for r in range(h):
                    s = start + (r >> 3) * line + (r & 7) * 8
                    row = b"".join([px[k:k + 8] for k in range(s, s + line, 64)])
                    if not any(row):
                        continue
                    if fx:
                        row = row[::-1]
                    if slot:
                        row = row.translate(recolor)
                    p = (cy + y + (h - 1 - r if fy else r)) * W + cx + x
                    if 0 not in row:
                        out[p:p + w] = row
                    else:
                        for v in row:
                            if v:
                                out[p] = v
                            p += 1
        return out

    def covers(self, x, y):
        """[(stored pixel, first colour of its group, value)] of the pieces at a spot, front to back."""
        i = y // self.ch * self.columns + x // self.cw
        if i >= self.cells:
            return []
        cx, cy = self.corner(i)
        x, y, out = x - cx, y - cy, []
        for px, py, w, h, fx, fy, start, slot in self.pieces[i]:
            a, b = x - px, y - py
            if 0 <= a < w and 0 <= b < h:
                a, b = w - 1 - a if fx else a, h - 1 - b if fy else b
                q = start + ((b >> 3) * (w >> 3) + (a >> 3)) * 64 + (b & 7) * 8 + (a & 7)
                out.append((q, 16 * slot, self.px[q]))
        return out

    def _bitmap_places(self):
        """{tile pixel: pixel in the bitmap copy}: the same pieces, stored row by row instead of tile by tile."""
        out = {}
        for cell in self.pieces:
            for _, _, w, h, _, _, start, _ in cell:
                for b in range(h):
                    for a in range(w):
                        out[start + ((b >> 3) * (w >> 3) + (a >> 3)) * 64 + (b & 7) * 8 + (a & 7)] = start + b * w + a
        return out

    def store(self, rom_entry, writes):
        def put(d, spots):
            _, o, _ = tile_data(d)
            for q, v in spots:
                if self.bpp == 8:
                    d[o + q] = v
                else:
                    shift = 4 * (q & 1)
                    d[o + (q >> 1)] = d[o + (q >> 1)] & ~(15 << shift) & 255 | v << shift
        put(rom_entry("SPR_NCGR", self.n), writes.items())
        copy = rom_entry.bitmap_copy(self.n)
        if copy >= 0:
            places = self._bitmap_places()
            put(rom_entry("SPR_NCBR", copy), [(places[q], v) for q, v in writes.items()])

    def redraw(self, writes):
        px = bytearray(self.px)
        for q, v in writes.items():
            px[q] = v
        return self._draw(bytes(px))


class Tables:
    """Which files make each background and map."""

    def __init__(self, arm9):
        self.backgrounds = [struct.unpack_from("<3I", arm9, BACKGROUND_TABLE - 0x02000000 + 12 * i)
                            for i in range(KINDS["backgrounds"])]
        self.maps, self.used_by = [()] * KINDS["maps"], {}
        for m in range(MAPS):
            row = struct.unpack_from("<6h", arm9, MAP_TABLE - 0x02000000 + 16 * m)
            for layer, files in (("ground", row[:3]), ("upper", row[3:])):
                if files[0] >= 0:
                    self.maps[files[0]] = self.maps[files[0]] or files
                    self.used_by.setdefault(files[0], []).append((m, layer))

    def with_map(self, files):
        """The same with one more picture: (screen, tiles, palette)."""
        self.maps += [()] * (files[0] + 1 - len(self.maps))
        self.maps[files[0]] = self.maps[files[0]] or tuple(files)
        return self

    def files(self, kind, n):
        return getattr(self, kind)[n]

    def sharing(self, kind, part, i):
        """Pictures whose screen, tiles or palette (part 0, 1, 2) is file i."""
        return [n for n, f in enumerate(getattr(self, kind)) if f and f[part] == i]


def flips(tile):
    """{(flip x, flip y): the 64 pixels turned that way}"""
    rows = [tile[i:i + 8] for i in range(0, 64, 8)]
    return {(x, y): b"".join(row[::-1] if x else row for row in (rows[::-1] if y else rows))
            for x in (0, 1) for y in (0, 1)}


def split_tiles(data, bpp):
    if bpp == 4:
        px = bytearray(2 * len(data))
        px[::2], px[1::2] = data.translate(LOW), data.translate(HIGH)
        data = bytes(px)
    return [data[i:i + 64] for i in range(0, len(data) - 63, 64)]


class Screen(Picture):
    """A background or one layer of a map: a grid of 8x8 blocks, each showing a tile, maybe flipped, in one colour group."""
    cells = columns = 1

    def __init__(self, kind, get, n, tables):
        self.kind, self.n, self.tables = kind, n, tables
        self.paks = ("BG_%s" if kind == "backgrounds" else "MAP_%s")
        screen, self.tiles_file, pal = tables.files(kind, n)
        d = get(self.paks % "NSCR", screen)
        self.w, self.h, self.entries = self.read_entries(d)
        self.cw, self.ch = self.w, self.h
        # wide or tall screens are stored in blocks of 256x256, except in the third format
        block = (self.w, self.h) if struct.unpack_from("<H", d, sections(d)[b"NRCS"] + 14)[0] == 2 else (256, 256)
        self.spots = [(bx + x, by + y) for by in range(0, self.h, block[1]) for bx in range(0, self.w, block[0])
                      for y in range(0, min(block[1], self.h - by), 8) for x in range(0, min(block[0], self.w - bx), 8)]
        t = get(self.paks % "NCGR", self.tiles_file)
        self.bpp, o, size = tile_data(t)
        self.tiles = split_tiles(bytes(t[o:o + size]), self.bpp)
        self.read_palette(self.paks % "NCLR", pal, get(self.paks % "NCLR", pal), {e >> 12 for e in self.entries})
        self.sheet = bytearray(self.w * self.h)
        for e, (x, y) in zip(self.entries, self.spots):
            block = self.shown(e)
            for r in range(8):
                p = (y + r) * self.w + x
                self.sheet[p:p + 8] = block[8 * r:8 * r + 8]

    @staticmethod
    def read_entries(d):
        o = sections(d)[b"NRCS"] + 8
        w, h = struct.unpack_from("<HH", d, o)
        return w, h, list(struct.unpack_from("<%dH" % (w * h // 64), d, o + 12))

    def shown(self, e):
        """The 64 palette numbers of a grid entry."""
        if e & 1023 >= len(self.tiles):
            return bytes(64)
        tile = self.tiles[e & 1023]
        if e & 0xC00:
            tile = flips(tile)[e >> 10 & 1, e >> 11 & 1]
        base = e >> 12 << 4 if self.bpp == 4 else 0
        return bytes(v and v + base for v in tile) if base else tile

    def covers(self, x, y):
        return [(0, base, 0) for base in range(0, len(self.palette), self.group) if self.where[base] is not None]

    def solve(self, palette, img):
        """({grid position: (colour group, 64 pixels)}, notes): the edited blocks."""
        have, want = codes(self, palette), wanted_codes(self, img)
        numbers = {}        # per group: colour code -> pixel value
        for base in range(0, len(palette), self.group):
            if self.where[base] is not None:
                t = numbers[base >> 4 if self.bpp == 4 else 0] = {CLEAR: 0}
                for v in range(1, self.group):
                    t.setdefault(palette[base + v] & 0x7FFF, v)
        out, bad, mixed = {}, {}, []
        for k, (x, y) in enumerate(self.spots):
            at = [i for r in range(8) for i in range((y + r) * self.w + x, (y + r) * self.w + x + 8)]
            new = [want[i] for i in at]
            if new == [have[i] for i in at]:
                continue
            slot = self.entries[k] >> 12 if self.bpp == 4 else 0
            need = set(new)
            fits = [g for g in [slot, *numbers] if g in numbers and need <= numbers[g].keys()]
            if fits:
                t = numbers[fits[0]]
                keep = fits[0] == slot      # pixels that did not change keep their exact number
                out[k] = fits[0], bytes(self.sheet[i] & (self.group - 1) if keep and have[i] == c else t[c]
                                        for i, c in zip(at, new))
                continue
            unknown = {c for c in need if not any(c in t for t in numbers.values())}
            for i, c in zip(at, new):
                if c in unknown:
                    bad.setdefault(("colour", c), []).append(i)
            if not unknown:
                mixed.append(at[0])
        if bad or mixed:
            text = [explain(self, palette, kind, c, at) for (kind, c), at in summary(bad)]
            if mixed:
                text.append("%d block%s of 8x8 pixels, first at %s, mix colours of different groups of 16: each block can use "
                            "only one group (a group is 16 lines in a row of the .pal file)" % (
                                len(mixed), "s" * (len(mixed) != 1), spot(self, mixed[0])))
            raise GraphicsError("; ".join(text))
        return out, []

    def store(self, rom_entry, blocks):
        """Put the blocks into the current screen and tiles, which other edited pictures may have changed already.
        A tile that something else still shows is never changed: the block gets another tile. Returns notes."""
        screen = rom_entry(self.paks % "NSCR", self.tables.files(self.kind, self.n)[0])
        at = sections(screen)[b"NRCS"] + 20
        data = rom_entry(self.paks % "NCGR", self.tiles_file)
        _, o, size = tile_data(data)
        tiles = split_tiles(bytes(data[o:o + size]), self.bpp)
        fixed, before = {0}, set()      # tiles that must stay as they are; tiles in use before this edit
        for n in self.tables.sharing(self.kind, 1, self.tiles_file):
            entries = self.read_entries(rom_entry(self.paks % "NSCR", self.tables.files(self.kind, n)[0]))[2]
            before.update(e & 1023 for e in entries)
            fixed.update(e & 1023 for k, e in enumerate(entries) if n != self.n or k not in blocks)
        new, later, entries = {}, [], self.read_entries(screen)[2]
        for k, (slot, px) in blocks.items():
            e = entries[k]
            t, turn = e & 1023, (e >> 10 & 1, e >> 11 & 1)
            px = flips(px)[turn]
            if t < len(tiles) and t not in fixed and new.get(t, px) == px:
                new[t] = px
                entries[k] = e if self.bpp == 8 else e & 0xFFF | slot << 12
            else:
                later.append((k, slot, flips(px)[turn]))
        known = {}                      # picture of a tile, in every direction -> (tile, turn)
        for t in [*sorted(fixed), *new]:
            if t < len(tiles):
                for turn, px in flips(new.get(t, tiles[t])).items():
                    known.setdefault(px, (t, turn))
        spare = [t for t in range(1, len(tiles)) if t not in fixed and t not in new]
        spare.sort(key=lambda t: (t not in before, any(tiles[t])))      # freed by the edit, then empty, then leftovers
        extra, missing = 0, set()
        for k, slot, px in later:
            if px not in known:
                if not spare:
                    missing.add(min(flips(px).values()))
                    continue
                t = spare.pop(0)
                extra += t not in before
                new[t] = px
                for turn, p in flips(px).items():
                    known.setdefault(p, (t, turn))
            t, turn = known[px]
            entries[k] = t | turn[0] << 10 | turn[1] << 11 | (entries[k] & 0xF000 if self.bpp == 8 else slot << 12)
        if missing:
            raise GraphicsError("it needs %d more different 8x8 blocks than the %d this picture can hold; repeat or simplify "
                                "parts of it (docs/graphics.md, Different blocks)" % (len(missing), len(tiles)))
        for t, px in new.items():
            q = o + 8 * self.bpp * t
            data[q:q + 8 * self.bpp] = px if self.bpp == 8 else bytes(a | b << 4 for a, b in zip(px[::2], px[1::2]))
        struct.pack_into("<%dH" % len(entries), screen, at, *entries)
        if extra and self.kind == "backgrounds":
            return ["the edit uses %d tile%s that the original picture leaves unused; check this screen in the game" % (
                extra, "s" * (extra != 1))]
        return []


class Walls:
    """Where nobody can walk: one bit per pixel, in 32-bit words with the leftmost pixel in the highest bit."""
    kind, cells, columns, palette, group = "walls", 1, 1, [0x7FFF, 0], 2

    def __init__(self, get, n):
        d = get("MAP_COLL", n)
        self.n = n
        self.w, self.h, stride, size = struct.unpack_from("<4I", d)
        self.cw, self.ch = self.w, self.h
        if stride != self.w or size * 8 != self.w * self.h or len(d) != 16 + size:
            raise GraphicsError("walls %d: unexpected size" % n)
        bits = bytearray(d[16:])
        bits[::4], bits[1::4], bits[2::4], bits[3::4] = bits[3::4], bits[2::4], bits[1::4], bits[::4]
        self.sheet = b"".join(map(BITS.__getitem__, bits))

    def read(self, path):
        """The sheet drawn in a PNG: black is blocked, white or transparent is free."""
        img = open_png(self, path)
        kinds = []
        for r, g, b, a in img.colors:
            level = (r + g + b) // 3
            kinds.append(0 if a < 128 or min(r, g, b) >= 224 else 1 if max(r, g, b) < 32 else 2 + level)
        sheet = bytearray(min(kinds[p], 2) for p in img.pixels)
        wrong = sheet.count(2)
        if wrong:
            p = sheet.index(2)
            raise GraphicsError("%s: use only black (blocked) and white (free); %d pixel(s) have another colour, the first "
                                "at %d,%d" % (rel(path), wrong, p % self.w, p // self.w))
        return bytes(sheet)

    def pack(self, sheet):
        out = bytearray(int(sheet[p:p + 8].translate(DIGITS), 2) for p in range(0, len(sheet), 8))
        out[::4], out[1::4], out[2::4], out[3::4] = out[3::4], out[2::4], out[1::4], out[::4]
        return out


BITS = [bytes(v >> 7 - i & 1 for i in range(8)) for v in range(256)]
DIGITS = bytes([48, 49]) + bytes(254)


def load(kind, get, n, tables):
    """The original picture n of a kind."""
    if kind == "sprites":
        return Sprite(get, n)
    if kind == "walls":
        return Walls(get, n)
    return Plate(get, n) if kind == "plates" else Screen(kind, get, n, tables)


# --- export ------------------------------------------------------------------
def from_extracted(ex):
    ext = {"NCGR": "ncg", "NCLR": "ncl", "NCER": "nce", "NSCR": "nsc", "DATA": "bin", "COLL": "bin"}

    def get(pak, i):
        with open(os.path.join(ex, "pak", pak, "%04d.%s" % (i, ext[pak[-4:]])), "rb") as fh:
            return fh.read()
    return get


def read_arm9(ex):
    with open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb") as fh:
        return fh.read()


def clear_numbers(pic):
    return range(0, len(pic.palette), pic.group)


def sprite_names(ex):
    """{sprite: "agumon_field"} for the sprites listed in the species table."""
    import species_table as st
    arm9, out = read_arm9(ex), {}
    for r in st.load(ex):
        ids = struct.unpack_from("<6h", arm9, st.TEXT + r["text_rec"] * st.TEXT_SIZE - st.BASE)
        name = plain(r["name"])
        for column, what in ((0, "field"), (2, "face"), (3, "battle"), (4, "small"), (5, "plate_outline")):
            if ids[column] >= 0:
                out.setdefault(ids[column], "%s_%s" % (name, what))
    return out


def plain(name):
    return re.sub(r"[^a-z0-9]+", "_", name.lower()).strip("_")


def map_names(ex, tables):
    """{screen: "chip_forest_map2061_ground"}: place name and id of the first map that shows it."""
    import encounters
    import pak
    import tables as decoders
    with open(os.path.join(ex, "data/MSG/MESPAK01.PAK"), "rb") as fh:
        d = fh.read()
    places = decoders.decode_msg_page(pak.read_entry(d, pak.entries(d)[3]))
    records = {}
    for m in encounters.load(ex)[0]:        # map id, row of the map table, ..., [5] place name (-1 = none)
        place = encounters.s32(m[5])
        records.setdefault(m[1], "%smap%d" % (plain(places[place]) + "_" if place >= 0 else "", m[0]))
    return {screen: "%s_%s" % (records.get(uses[0][0], "unused"), uses[0][1]) for screen, uses in tables.used_by.items()}


def wall_names(ex):
    """{walls: "chip_forest_map2061"}: place name and id of the first map that uses them."""
    import map_data
    names, out = map_data.Places.from_extracted(ex).rows(), {}
    for m, r in enumerate(map_data.map_rows(read_arm9(ex))):
        out.setdefault(r[1], plain(re.sub(r"map (\d+).*", r"map\1", names.get(m, "unused"))))
    return out


def write_pal(path, palette):
    with open(path, "w", newline="\r\n") as fh:
        fh.write("JASC-PAL\n0100\n%d\n" % len(palette))
        fh.writelines("%d %d %d\n" % rgb(c) for c in palette)


def _export_one(job):
    ex, out, kind, n, name = job
    pic = load(kind, from_extracted(ex), n, Tables(read_arm9(ex)))
    stem = "%04d%s" % (n, "_" + name if name else "")
    path = os.path.join(out, kind, stem)
    png.write(path + ".png", pic.w, pic.h, pic.sheet, [rgb(c) for c in pic.palette],
              () if kind == "walls" else clear_numbers(pic))
    if kind != "walls":
        write_pal(path + ".pal", pic.palette)
    line = "%s/%s.png\t%d\t%dx%d\t%d\t%d" % (kind, stem, pic.cells, pic.cw, pic.ch, pic.columns, len(pic.palette))
    return line + ("\t%d of %d" % (len({e & 1023 for e in pic.entries}), len(pic.tiles)) if isinstance(pic, Screen) else "")


def export(ex="extracted", out=None, only=None):
    import multiprocessing
    out = out or os.path.join(ex, "graphics")
    names, jobs = {"sprites": sprite_names(ex), "maps": map_names(ex, Tables(read_arm9(ex))), "walls": wall_names(ex)}, []
    for kind, count in KINDS.items():
        os.makedirs(os.path.join(out, kind), exist_ok=True)
        jobs += [(ex, out, kind, n, names.get(kind, {}).get(n))
                 for n in (range(count) if only is None else [n for k, n in only if k == kind])]
    with multiprocessing.Pool(max(1, min(8, (os.cpu_count() or 2) - 1))) as pool:
        lines = pool.map(_export_one, jobs, 16)
    if only is None:
        with open(os.path.join(out, "index.txt"), "w", encoding="utf-8") as fh:
            fh.write("# file\tpictures\tsize of one\tpictures per row\tcolours\t8x8 blocks used\n" + "\n".join(lines) + "\n")
    print("%d pictures -> %s" % (len(lines), out))


def area(kind, n, path, ex="extracted"):
    pic = load(kind, from_extracted(ex), n, Tables(read_arm9(ex)))
    png.write(path, pic.w, pic.h, bytes(1 if pic.covers(x, y) else 0 for y in range(pic.h) for x in range(pic.w)),
              [(90, 90, 90), (255, 255, 255)])


# --- import ------------------------------------------------------------------
def read_pal(path, pic):
    with open(path, encoding="latin-1") as fh:
        lines = [x.strip() for x in fh if x.strip()]
    if lines[:1] != ["JASC-PAL"] or len(lines) < 3:
        raise GraphicsError("not a JASC-PAL palette")
    try:
        colors = [tuple(int(v) for v in x.split()[:3]) for x in lines[3:]]
    except ValueError:
        colors = [()]
    if any(len(c) != 3 or not all(0 <= v <= 255 for v in c) for c in colors):
        raise GraphicsError("every colour must be three numbers from 0 to 255")
    if len(colors) != len(pic.palette):
        raise GraphicsError("it has %d colours, the original has %d" % (len(colors), len(pic.palette)))
    return [code(c) for c in colors]


def codes(pic, palette):
    """Colour code of every pixel of the original picture."""
    clear = clear_numbers(pic)
    table = [CLEAR if i in clear else palette[i] & 0x7FFF for i in range(len(palette))]
    return [table[v] for v in pic.sheet]


def wanted_codes(pic, img):
    """Colour code of every pixel of the edited picture."""
    table = [code(c) if c[3] >= 128 else CLEAR for c in img.colors]
    if 0 in pic.sheet and CLEAR not in table:       # the editor dropped the transparency
        back = [pic.palette[i] & 0x7FFF for i in clear_numbers(pic)]
        real = {pic.palette[v] & 0x7FFF for v in set(pic.sheet) if v % pic.group}
        if table[img.pixels[pic.sheet.index(0)]] not in back or set(back) & real:
            raise GraphicsError("its transparency is gone: save it with a transparent background")
        table = [CLEAR if c in back else c for c in table]
    return [table[v] for v in img.pixels]


def spot(pic, i):
    x, y = i % pic.w, i // pic.w
    text = "x %d, y %d" % (x, y)
    if pic.cells > 1:
        text += " (picture %d)" % (y // pic.ch * pic.columns + x // pic.cw)
    return text


def place(pic, palette, i, want, writes, numbers):
    """Choose the stored pixels that make spot i show `want`; add them to writes. Returns an error or None."""
    spots = pic.covers(i % pic.w, i // pic.w)
    if want == CLEAR:
        options = [[(q, 0) for q, _, v in spots if v]]
    else:
        if not spots:
            return "outside", want
        front = next((k for k, s in enumerate(spots) if s[2]), 0)
        options = []
        for k in [front] + list(range(front)) + list(range(front + 1, len(spots))):
            q, base, _ = spots[k]
            if (base, want) not in numbers:
                group = palette[base:base + pic.group]
                numbers[base, want] = next((v for v in range(1, len(group)) if group[v] & 0x7FFF == want), None)
            if numbers[base, want] is not None:
                options.append([(s[0], 0) for s in spots[:k] if s[2]] + [(q, numbers[base, want])])
        if not options:
            stored = {c & 0x7FFF for j, c in enumerate(palette) if j % pic.group}
            return ("group" if want in stored else "colour"), want
    for option in options:
        if all(writes.get(q, v) == v for q, v in option) and len(dict(option)) == len(set(option)):
            writes.update(option)
            return None
    return "shared", want


def nearest(pic, palette, i, want):
    def distance(c):
        return sum((a - b) ** 2 for a, b in zip(rgb(c), rgb(want)))
    usable = [c & 0x7FFF for _, base, _ in pic.covers(i % pic.w, i // pic.w) for c in palette[base + 1:base + pic.group]]
    return css(min(usable, key=distance))


def solve(pic, palette, img):
    """({stored pixel: value}, notes) that turn the original into the edited picture."""
    have, want = codes(pic, palette), wanted_codes(pic, img)
    edited = [i for i, (a, b) in enumerate(zip(have, want)) if a != b]
    writes, numbers, bad = {}, {}, {}
    for i in edited:
        e = place(pic, palette, i, want[i], writes, numbers)
        if e:
            bad.setdefault(e, []).append(i)
    if bad:
        raise GraphicsError("; ".join(explain(pic, palette, kind, c, at) for (kind, c), at in summary(bad)))
    if not writes:
        return {}, []
    old, pic.sheet = pic.sheet, pic.redraw(writes)
    now, pic.sheet = codes(pic, palette), old
    touched = set(edited)
    wrong = [i for i in edited if now[i] != want[i]]
    if wrong:
        raise GraphicsError(explain(pic, palette, "shared", 0, wrong))
    also = sorted({i // pic.w // pic.ch * pic.columns + i % pic.w // pic.cw
                   for i, (a, b) in enumerate(zip(now, have)) if a != b and i not in touched})
    notes = ["the edit also shows in picture %s, which uses the same stored pixels" % ", ".join(map(str, also[:12]))
             + (", ..." if len(also) > 12 else "")] if also else []
    return writes, notes


def summary(bad):
    """At most one entry per kind of problem, except a few for unknown colours."""
    out, merged = [], {}
    for (kind, c), at in bad.items():
        if kind in ("outside", "shared"):
            merged.setdefault((kind, 0), []).extend(at)
        else:
            out.append(((kind, c), at))
    out.sort(key=lambda e: -len(e[1]))
    extra = len(out) - 4
    if extra > 0:
        out = out[:4] + [(("more", extra), [])]
    return out + [(k, sorted(v)) for k, v in merged.items()]


def explain(pic, palette, kind, c, at):
    if kind == "more":
        return "and %d more colours" % c
    count = "%d pixel%s, first at %s" % (len(at), "s" * (len(at) != 1), spot(pic, at[0]))
    if kind == "outside":
        return "drawn outside the area this picture can use (%s); `python3 tools/graphics.py area %s %d area.png` shows that area" % (
            count, pic.kind, pic.n)
    if kind == "shared":
        return "two places that use the same stored pixels were drawn differently (%s)" % count
    return "colour %s is %s (%s), nearest: %s" % (
        css(c), "not in the palette" if kind == "colour" else "in the palette, but this part cannot use it", count,
        nearest(pic, palette, at[0], c))


def recolored(pic, img):
    """New palette if a palette PNG has the original pixels but other colours, else None."""
    if not img.indexed or bytes(img.pixels) != bytes(pic.sheet):
        return None
    out = list(pic.palette)
    for v in set(pic.sheet):
        if v % pic.group and code(img.colors[v]) != out[v] & 0x7FFF:
            out[v] = code(img.colors[v])
    return out if out != pic.palette else None


def palette_edit(pic, png_path=None, pal_path=None):
    """{colour number: new colour} from an edited .pal, or else from a PNG with the original pixels in other colours."""
    new = None
    if pal_path:
        try:
            new = read_pal(pal_path, pic)
        except GraphicsError as e:
            raise GraphicsError("%s: %s" % (rel(pal_path), e))
        for i, c in enumerate(new):
            if c != pic.palette[i] & 0x7FFF and pic.where[i] is None:
                raise GraphicsError("%s: colour %d is not stored in the game, so it cannot be changed" % (rel(pal_path), i))
    edits = {i: c for i, c in enumerate(new or []) if c != pic.palette[i] & 0x7FFF}
    if png_path and not edits:
        new = recolored(pic, open_png(pic, png_path))
        edits = {i: c for i, c in enumerate(new or []) if c != pic.palette[i]}
    return edits


def open_png(pic, path):
    try:
        img = png.read(path)
        if (img.w, img.h) != (pic.w, pic.h):
            raise GraphicsError("it is %dx%d, the original is %dx%d" % (img.w, img.h, pic.w, pic.h))
    except (GraphicsError, png.PngError) as e:
        raise GraphicsError("%s: %s" % (rel(path), e))
    return img


def pixel_edit(pic, path, palette):
    """(edits for pic.store, notes) from a PNG drawn in the colours of `palette` or the original ones."""
    img = open_png(pic, path)
    if recolored(pic, img):
        return {}, []
    try:
        try:
            return pic.solve(palette, img)
        except GraphicsError:
            if palette == pic.palette:
                raise
            try:
                return pic.solve(pic.palette, img)
            except GraphicsError:
                pass
            raise
    except GraphicsError as e:
        raise GraphicsError("%s: %s" % (rel(path), e))


def rel(path):
    return os.path.relpath(path, ROOT)


def edited_files(folder=FOLDER, counts=KINDS):
    """{(kind, number): {".png": path, ".pal": path}}"""
    out, bad = {}, []
    for d, dirs, files in os.walk(folder):
        dirs.sort()
        for f in sorted(files):
            stem, ext = os.path.splitext(f)
            ext, path, kind = ext.lower(), os.path.join(d, f), os.path.relpath(d, folder)
            if ext not in (".png", ".pal") or f.startswith("."):
                continue
            m = re.match(r"(\d{4})(?!\d)", stem)
            if kind not in KINDS:
                bad.append("%s: put it in graphics/%s" % (rel(path), " or graphics/".join(KINDS)))
            elif not m or int(m.group(1)) >= counts[kind]:
                bad.append("%s: the name must start with the 4-digit number of the original (0000 to %04d)" % (
                    rel(path), counts[kind] - 1))
            elif ext in out.setdefault((kind, int(m.group(1))), {}):
                bad.append("%s: %s has the same number" % (rel(path), rel(out[kind, int(m.group(1))][ext])))
            else:
                out[kind, int(m.group(1))][ext] = path
    if bad:
        raise GraphicsError("\n".join(bad))
    return out


class RomEntries:
    """The entries being edited; `original` reads the unedited ones."""

    def __init__(self, rom):
        self.rom = rom

    def __call__(self, pak, i):
        return self.rom.pak(pak + ".PAK").entries[i]

    def original(self, pak, i):
        return self.rom.pak(pak + ".PAK").orig[i]

    def bitmap_copy(self, n):
        return struct.unpack_from("<h", self.rom.arm9.orig, BITMAP_TABLE - 0x02000000 + 2 * n)[0]


def merge_palettes(jobs, tables, warnings):
    """Join the colour edits of all pictures: several backgrounds or maps can share a palette.
    Returns {palette file: {offset: (colour, path)}}."""
    out, errors, edited = {}, [], {}
    for pic, f, edits in jobs:
        path = rel(f.get(".pal") or f[".png"])
        for i, c in edits.items():
            old = out.setdefault(pic.palette_file, {}).setdefault(pic.where[i], (c, path))
            if old[0] != c:
                errors.append("%s and %s share a palette but give colour %d different values" % (old[1], path, i))
                break
        if edits:
            edited.setdefault(pic.palette_file, []).append((pic, path))
    if errors:
        raise GraphicsError("\n".join(errors))
    for (_, i), pics in edited.items():
        pic, path = pics[0]
        if isinstance(pic, Screen):
            others = [n for n in tables.sharing(pic.kind, 2, i) if n not in [p.n for p, _ in pics]]
            if others:
                warnings.append("%s: %s %s use%s the same palette and change%s colour too" % (
                    path, pic.kind, ", ".join("%04d" % n for n in others[:8]) + (", ..." if len(others) > 8 else ""),
                    *("" if len(others) > 1 else "s",) * 2))
    return out


def apply(rom, folder=FOLDER, warnings=None):
    """Put the edited pictures into the ROM. Returns how many differ from the original."""
    warnings = [] if warnings is None else warnings
    try:
        new_maps, new_walls = getattr(rom, "new_pictures", ((), 0))     # records of data/maps.txt
        files = edited_files(folder, {**KINDS, "maps": KINDS["maps"] + len(new_maps), "walls": KINDS["walls"] + new_walls})
        if not files:
            return 0
        entry, tables = RomEntries(rom), Tables(rom.arm9.orig)
        for f in new_maps:
            tables.with_map(f)
        jobs, errors, count = [], [], 0
        for (kind, n), f in sorted(files.items()):
            pic = load(kind, entry.original, n, tables)
            if kind == "walls":
                try:
                    if ".pal" in f:
                        raise GraphicsError("%s: walls have no palette" % rel(f[".pal"]))
                    sheet = pic.read(f[".png"])
                    if sheet != pic.sheet:
                        entry("MAP_COLL", n)[16:] = pic.pack(sheet)
                        count += 1
                except GraphicsError as e:
                    errors.append(str(e))
                continue
            try:
                jobs.append((pic, f, palette_edit(pic, f.get(".png"), f.get(".pal"))))
            except GraphicsError as e:
                errors.append(str(e))
        colors = merge_palettes(jobs, tables, warnings)
    except GraphicsError as e:
        sys.exit(str(e))
    for name, edits in colors.items():
        for at, (c, _) in edits.items():
            struct.pack_into("<H", entry(*name), at, c)
    for pic, f, own in jobs:
        path, edits = f.get(".png"), {}
        if path:
            new = colors.get(pic.palette_file, {})
            palette = [new[w][0] if w in new else c for w, c in zip(pic.where, pic.palette)]
            try:
                edits, notes = pixel_edit(pic, path, palette)
                if edits:
                    try:
                        notes += pic.store(entry, edits) or []
                    except GraphicsError as e:
                        raise GraphicsError("%s: %s" % (rel(path), e))
                warnings += ["%s: %s" % (rel(path), t) for t in notes]
            except GraphicsError as e:
                errors.append(str(e))
        count += bool(edits or own)
    if errors:
        sys.exit("\n".join(errors) + "\n%d picture(s) cannot be used" % len(errors))
    return count


def main(argv):
    if argv[1:2] == ["export"]:
        only = None
        if "--png" in argv:
            k = argv.index("--png")
            only, argv = [(argv[k + 1], int(n)) for n in argv[k + 2:]], argv[:k]
        export(*argv[2:4], only=only)
    elif argv[1:2] == ["area"] and len(argv) == 5 and argv[2] in KINDS:
        area(argv[2], int(argv[3]), argv[4])
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
