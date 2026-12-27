"""Minimal PNG reader and writer (no extra packages needed).

write(path, w, h, pixels, palette, clear)   palette PNG, 8 bits per pixel; `clear` = palette numbers that are transparent
read(path) -> Image                         every kind of PNG except interlaced ones
"""
import struct
import zlib

SIGNATURE = b"\x89PNG\r\n\x1a\n"
CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}


class PngError(Exception):
    pass


class Image:
    """w, h; colors[i] = (r, g, b, a) of every distinct pixel value, pixels = list of numbers into `colors`.
    For a palette PNG `colors` is its palette, so pixels are the palette numbers."""

    def __init__(self, w, h, pixels, colors, indexed):
        self.w, self.h, self.pixels, self.colors, self.indexed = w, h, pixels, colors, indexed


def _chunk(kind, data):
    return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data))


def write(path, w, h, pixels, palette, clear=()):
    rows = b"".join(b"\0" + bytes(pixels[y * w:y * w + w]) for y in range(h))
    out = SIGNATURE + _chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 3, 0, 0, 0))
    out += _chunk(b"PLTE", b"".join(bytes(c) for c in palette))
    if clear:
        out += _chunk(b"tRNS", bytes(0 if i in clear else 255 for i in range(max(clear) + 1)))
    out += _chunk(b"IDAT", zlib.compress(rows, 6)) + _chunk(b"IEND", b"")
    with open(path, "wb") as fh:
        fh.write(out)


def _unfilter(raw, h, stride, bpp):
    if len(raw) < h * (stride + 1):
        raise PngError("the picture data is cut short")
    out, prev = bytearray(), bytearray(stride)
    for y in range(h):
        p = y * (stride + 1)
        kind, row = raw[p], bytearray(raw[p + 1:p + 1 + stride])
        if kind == 1:
            for i in range(bpp, stride):
                row[i] = (row[i] + row[i - bpp]) & 255
        elif kind == 2:
            row = bytearray((a + b) & 255 for a, b in zip(row, prev))
        elif kind == 3:
            for i in range(stride):
                row[i] = (row[i] + (((row[i - bpp] if i >= bpp else 0) + prev[i]) >> 1)) & 255
        elif kind == 4:
            for i in range(stride):
                a, c = (row[i - bpp], prev[i - bpp]) if i >= bpp else (0, 0)
                b = prev[i]
                pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
                row[i] = (row[i] + (a if pa <= pb and pa <= pc else b if pb <= pc else c)) & 255
        elif kind:
            raise PngError("unknown row filter %d" % kind)
        out += row
        prev = row
    return bytes(out)


def read(path):
    with open(path, "rb") as fh:
        d = fh.read()
    if d[:8] != SIGNATURE:
        raise PngError("this is not a PNG file")
    try:
        return _read(d)
    except (struct.error, zlib.error, IndexError, KeyError) as e:
        raise PngError("the file is damaged (%s)" % e)


def _read(d):
    o, plte, trns, idat, head = 8, b"", None, [], None
    while o + 8 <= len(d):
        n, kind = struct.unpack_from(">I4s", d, o)
        body = d[o + 8:o + 8 + n]
        o += 12 + n
        if kind == b"IHDR":
            head = struct.unpack(">IIBBBBB", body)
        elif kind == b"PLTE":
            plte = body
        elif kind == b"tRNS":
            trns = body
        elif kind == b"IDAT":
            idat.append(body)
        elif kind == b"IEND":
            break
    if head is None:
        raise PngError("the file is damaged (no header)")
    w, h, depth, ctype, _, _, interlace = head
    if interlace:
        raise PngError("save it without interlacing")
    ch = CHANNELS[ctype]
    stride = (w * ch * depth + 7) // 8
    data = _unfilter(zlib.decompress(b"".join(idat)), h, stride, max(1, ch * depth // 8))
    if depth < 8:                       # grey or palette, several pixels per byte
        per, mask = 8 // depth, (1 << depth) - 1
        table = [bytes(b >> (8 - depth * (k + 1)) & mask for k in range(per)) for b in range(256)]
        data = b"".join(b"".join([table[b] for b in data[y * stride:(y + 1) * stride]])[:w] for y in range(h))
    if ctype == 3:
        colors = [tuple(plte[i:i + 3]) + (trns[i // 3] if trns and i // 3 < len(trns) else 255,)
                  for i in range(0, len(plte) - 2, 3)]
        if data and max(data) >= len(colors):
            raise PngError("the file is damaged (pixel without a palette colour)")
        return Image(w, h, data, colors, True)
    clear = struct.unpack(">%dH" % (len(trns) // 2), trns) if trns else None
    size = ch * w * h
    vals = struct.unpack(">%dH" % size, data[:2 * size]) if depth == 16 else data
    groups = list(zip(*[vals[k::ch] for k in range(ch)]))
    number = {}
    pixels = [number.setdefault(g, len(number)) for g in groups]
    colors = []
    for g in number:
        a = 0 if clear == g else 255
        c = [v >> 8 for v in g] if depth == 16 else [v * 255 // ((1 << depth) - 1) for v in g]
        if ctype in (4, 6):
            a = c.pop()
        colors.append(tuple(c * 3 if len(c) == 1 else c) + (a,))
    return Image(w, h, pixels, colors, False)
