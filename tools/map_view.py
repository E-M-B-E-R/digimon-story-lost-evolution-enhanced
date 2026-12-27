#!/usr/bin/env python3
"""Draw the maps of a built ROM, with everything docs/maps.md describes marked on them (`make maps`).

  map_view.py <rom.nds> <outdir> [script ...]     default: every script that shows a map

One picture per script, twice the size of the map: walls are red, points are yellow crosses, areas are outlined
(blue: something happens when the player steps in; green: when the player presses A there; grey: other),
scenery objects are drawn, with their position in white.  Numbers are the ids.  Characters are not drawn.
"""
import os
import struct
import sys
import zlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import graphics  # noqa: E402
import map_data  # noqa: E402
import png  # noqa: E402
import script_asm  # noqa: E402
import script_dis  # noqa: E402

SCALE = 2
FONT = dict(zip("0123456789,", "75557 26227 71747 71717 55711 74717 74757 71111 75757 75717 00022".split()))   # 5 rows of 3 bits
YELLOW, BLUE, GREEN, GREY, WHITE, RED = ((255, 224, 0), (64, 160, 255), (64, 255, 96), (190, 190, 190), (255, 255, 255),
                                         (255, 0, 0))


class Canvas:
    def __init__(self, w, h):
        self.w, self.h, self.px = w, h, bytearray(3 * w * h)

    def dot(self, x, y, c):
        if 0 <= x < self.w and 0 <= y < self.h:
            self.px[3 * (y * self.w + x):3 * (y * self.w + x) + 3] = bytes(c)

    def line(self, x0, y0, x1, y1, c):
        n = max(abs(x1 - x0), abs(y1 - y0), 1)
        for i in range(n + 1):
            x, y = x0 + (x1 - x0) * i // n, y0 + (y1 - y0) * i // n
            self.dot(x, y, c)
            self.dot(x, y + 1, c)

    def text(self, x, y, s, c):
        """Small digits on a black box, kept inside the picture."""
        w = 8 * len(s) + 2
        x, y = max(0, min(x, self.w - w)), max(0, min(y, self.h - 12))
        for j in range(12):
            for i in range(w):
                self.dot(x + i, y + j, (0, 0, 0))
        for k, ch in enumerate(s):
            for j, bits in enumerate(FONT[ch]):
                for i in range(3):
                    if int(bits) >> 2 - i & 1:
                        for a, b in ((0, 0), (1, 0), (0, 1), (1, 1)):
                            self.dot(x + 2 + 8 * k + 2 * i + a, y + 1 + 2 * j + b, c)

    def save(self, path):
        rows = b"".join(b"\0" + self.px[3 * y * self.w:3 * (y + 1) * self.w] for y in range(self.h))
        with open(path, "wb") as fh:
            fh.write(png.SIGNATURE + png._chunk(b"IHDR", struct.pack(">IIBBBBB", self.w, self.h, 8, 2, 0, 0, 0))
                     + png._chunk(b"IDAT", zlib.compress(rows, 4)) + png._chunk(b"IEND", b""))


class Entries:
    """graphics.py's reader for the entries of a finished ROM."""

    def __init__(self, rom):
        self.rom = rom

    def __call__(self, pak, i):
        return bytes(self.rom.pak(pak + ".PAK").entries[i])


def first_cell(anim, n):
    """The cell shown first by animation n of a NANR file."""
    o = graphics.sections(anim)[b"KNBA"] + 8
    count, _, seqs, frames, data = struct.unpack_from("<HHIII", anim, o)
    if n >= count:
        return None
    first = struct.unpack_from("<I", anim, o + seqs + 16 * n + 12)[0]
    at = struct.unpack_from("<I", anim, o + frames + first)[0]
    return struct.unpack_from("<H", anim, o + data + at)[0]


def paint(px, w, h, pic, left, top, box=None):
    """Draw a picture (or a box of its sheet) over the RGB pixels of the map."""
    colors = [bytes(graphics.rgb(c)) for c in pic.palette]
    bx, by, bw, bh = box or (0, 0, pic.w, pic.h)
    for y in range(max(0, -top), min(bh, h - top)):
        row = pic.sheet[(by + y) * pic.w + bx:(by + y) * pic.w + bx + bw]
        if not any(row):
            continue
        for x in range(max(0, -left), min(bw, w - left)):
            if row[x] % pic.group:
                p = 3 * ((top + y) * w + left + x)
                px[p:p + 3] = colors[row[x]]


def map_row(raw):
    """Row of the map table a script loads, or None."""
    return next((a[1] for op, a in script_dis.Script(raw).insns.values() if op == 50), None)


def draw(rom, script, path, tables):
    get, raw = Entries(rom), bytes(rom.pak(script_asm.PAK_NAME).entries[script])
    row = map_data.table_row(rom, map_row(raw))
    ids = map_data.sprite_ids(rom.arm9.data)
    info = map_data.unpack_info(get("MAP_INFO", row[0]), ids)
    walls = graphics.Walls(get, row[1])
    w, h = walls.w, walls.h
    layers = []
    for at in (2, 5):
        if row[at] >= 0:
            layers.append(graphics.Screen("maps", get, row[at], tables.with_map(row[at:at + 3])))
    px = bytearray(3 * w * h)
    paint(px, w, h, layers[0], 0, 0)

    def objects(over):
        # low depth is in front, so it is drawn last
        for n, x, y, anim, _, upper in sorted(info["object"], key=lambda o: (-o[4], o[2])):
            under = info["characters"] if upper == 2 else upper
            if (not under) != over:
                continue
            pic = graphics.Sprite(get, n)
            cell = first_cell(get("SPR_NANR", n), anim)
            if cell is None or cell >= pic.cells:
                continue
            box = cell % pic.columns * pic.cw, cell // pic.columns * pic.ch, pic.cw, pic.ch
            paint(px, w, h, pic, x - pic.origin[0], y - pic.origin[1], box)
    objects(False)
    if len(layers) > 1:
        paint(px, w, h, layers[1], 0, 0)
    objects(True)

    half = bytes(v * 5 >> 3 for v in range(256))
    dark = px.translate(half)
    c = Canvas(w * SCALE, h * SCALE)
    for y in range(h):
        line, cells = px[3 * w * y:3 * w * (y + 1)], walls.sheet[w * y:w * (y + 1)]
        out = bytearray(6 * w)
        for x in range(w):
            q = 3 * x
            rgb = line[q:q + 3]
            if cells[x]:
                d = dark[3 * w * y + q:3 * w * y + q + 3]
                rgb = bytes((d[0] + 95, d[1], d[2]))
            out[2 * q:2 * q + 6] = rgb + rgb
        c.px[12 * w * y:12 * w * y + 12 * w] = out + out

    points, areas = script_asm.position_lists(raw) or ((), ())
    kinds = {}
    for op, a in script_dis.Script(raw).insns.values():
        if op == 52:
            kinds.setdefault(a[0], a[2])
    for a in areas:
        color = {1: BLUE, 3: GREEN}.get(kinds.get(a[0]), GREY)
        p = [(2 * a[i], 2 * a[i + 1]) for i in (1, 3, 5, 7)]
        for k in range(4):
            c.line(*p[k], *p[(k + 1) % 4], color)
    marks = [(a[0], sum(a[1::2]) // 2, sum(a[2::2]) // 2, {1: BLUE, 3: GREEN}.get(kinds.get(a[0]), GREY)) for a in areas]
    for n, x, y, *_ in info["object"]:
        for d in range(-3, 4):
            c.dot(2 * x + d, 2 * y, WHITE)
            c.dot(2 * x, 2 * y + d, WHITE)
    spots = {}
    for i, x, y in points or ():
        spots.setdefault((x, y), []).append(i)
        for d in range(-5, 6):
            for e in (0, 1):
                c.dot(2 * x + d, 2 * y + e, YELLOW)
                c.dot(2 * x + e, 2 * y + d, YELLOW)
    for i, x, y, color in marks:
        c.text(x - 4 * len(str(i)), y - 6, str(i), color)
    for (x, y), ids in spots.items():
        c.text(2 * x + 5, 2 * y - 14, ",".join(map(str, sorted(ids))), YELLOW)
    c.save(path)


_rom = {}


def _job(job):
    from rompatch import Rom
    rom_path, script, path = job
    if rom_path not in _rom:
        rom = Rom(rom_path)
        _rom[rom_path] = rom, graphics.Tables(bytes(rom.arm9.data))
    draw(_rom[rom_path][0], script, path, _rom[rom_path][1])


def main(argv):
    import multiprocessing
    from rompatch import Rom
    if len(argv) < 3 or not all(a.isdigit() for a in argv[3:]):
        sys.exit(__doc__)
    rom = Rom(argv[1])
    places, pak = map_data.Places.from_rom(rom), rom.pak(script_asm.PAK_NAME)
    shown = [i for i in range(len(pak.orig)) if pak.orig[i][:4] == b"daeh" and map_row(bytes(pak.entries[i])) is not None]
    chosen = sorted(set(map(int, argv[3:]))) or shown
    wrong = [i for i in chosen if i not in shown]
    if wrong:
        sys.exit("script %s shows no map" % ", ".join("%04d" % i for i in wrong))
    os.makedirs(argv[2], exist_ok=True)
    jobs = []
    for i in chosen:
        name = graphics.plain("%s map%d" % (places.of_script(i), places.scripts.get(i, -1)))
        jobs.append((argv[1], i, os.path.join(argv[2], "%04d_%s.png" % (i, name))))
    if len(jobs) < 4:
        list(map(_job, jobs))
    else:
        with multiprocessing.Pool(max(1, min(8, (os.cpu_count() or 2) - 1))) as pool:
            pool.map(_job, jobs, 4)
    print("%d map%s -> %s" % (len(jobs), "s"[:len(jobs) != 1], argv[2]))


if __name__ == "__main__":
    main(sys.argv)
