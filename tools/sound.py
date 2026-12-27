#!/usr/bin/env python3
"""Music and sound effects (sound_data.sdat) as text, MIDI and WAV files.  See docs/sound.md.

  sound.py export [extracted_dir] [out]     every song and sound -> extracted/sound/  (or `make sound`)
  sound.py check                            read sound/ like the build does, and show how much memory each song needs
  sound.py play <song> [out.wav] [seconds]  render one with your edits, for example `play 20` or `play se009`
  sound.py play all                         render all 61 songs to build/sound/
  sound.py doc [out.md]                     write docs/sound_list.md: where each is played (or `make sound_list`)

A folder holds what one song or sound is made of:
  song.txt   the notes and commands        song.mid   the same as MIDI; use one of the two
  bank.txt   the instruments               00.wav...  the recordings the instruments play
  info.txt   volume, and which bank to use
The build takes edited files from sound/music/<name>/ and sound/effects/<name>/; only changed files need to be there.
"""
import collections
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import checks  # noqa: E402

FILE = "sound_data.sdat"
FOLDER = os.path.join(ROOT, "sound")
NAMES = os.path.join(ROOT, "symbols", "sounds.txt")
LIST = os.path.join(ROOT, "docs", "sound_list.md")
MAX_SONGS = 255
SONG_TABLE_WORDS, SONG_COUNT_WORDS = (0x0208C0B4, 0x0208C514), {0x0208BFEC: 0xE3550000, 0x0208C504: 0xE3530000}   # cmp r5/r3, #count
FIRST_SONG, SONGS = 272, 61                    # game's song n is entry 272 + n; sound n is entry n (tables 0x02121A60, 0x02121ADC)
MUSIC_HEAP = 0x28000                           # made at 0x0207AC64; sequence, bank and waves of the playing song
EFFECT_HEAP = 0x70000                          # all sounds that are loaded, and the index of the archive
HEAP_EXTRA = 0x400                             # heap headers and the clean-up records of the loader, rounded up
CLOCK = 16756991                               # timer value = CLOCK / rate
NOTES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]


class SoundError(ValueError):
    pass


# ---- numbers and notes

def note_name(n):
    return "%s%d" % (NOTES[n % 12], n // 12 - 1)


def note_number(text):
    m = re.match(r"([A-Ga-g])([#b]?)(-?\d)$", text)
    n = checks.integer(text, "note") if not m else \
        NOTES.index(m.group(1).upper()) + {"#": 1, "b": -1, "": 0}[m.group(2)] + 12 * (int(m.group(3)) + 1)
    if not 0 <= n <= 127:
        raise ValueError("note %s is out of range (C-1 to G9)" % text)
    return n


def varlen(n):
    out = [n & 127]
    while n > 127:
        n >>= 7
        out.append(n & 127 | 128)
    return bytes(reversed(out))


# ---- sequences (SSEQ)
# name -> (code, kind of operand, lowest, highest)

COMMANDS = {
    "rest": (0x80, "var", 0, 0xFFFFFFF), "program": (0x81, "var", 0, 32767),
    "track": (0x93, "track", 0, 15), "jump": (0x94, "label", 0, 0), "call": (0x95, "label", 0, 0),
    "pan": (0xC0, "u8", 0, 127), "volume": (0xC1, "u8", 0, 127), "main_volume": (0xC2, "u8", 0, 127),
    "transpose": (0xC3, "s8", -64, 63), "bend": (0xC4, "s8", -128, 127), "bend_range": (0xC5, "u8", 0, 127),
    "priority": (0xC6, "u8", 0, 127), "note_wait": (0xC7, "u8", 0, 1), "tie": (0xC8, "u8", 0, 1),
    "slide_from": (0xC9, "u8", 0, 127), "mod_depth": (0xCA, "u8", 0, 127), "mod_speed": (0xCB, "u8", 0, 127),
    "mod_type": (0xCC, "u8", 0, 2), "mod_range": (0xCD, "u8", 0, 127), "slide": (0xCE, "u8", 0, 1),
    "slide_time": (0xCF, "u8", 0, 255), "attack": (0xD0, "u8", 0, 127), "decay": (0xD1, "u8", 0, 127),
    "sustain": (0xD2, "u8", 0, 127), "release": (0xD3, "u8", 0, 127), "repeat": (0xD4, "u8", 0, 255),
    "expression": (0xD5, "u8", 0, 127), "mod_delay": (0xE0, "s16", 0, 32767), "tempo": (0xE1, "s16", 1, 1023),
    "sweep": (0xE3, "s16", -32768, 32767), "repeat_end": (0xFC, "", 0, 0), "return": (0xFD, "", 0, 0),
    "tracks": (0xFE, "u16", 0, 0xFFFF), "end": (0xFF, "", 0, 0),
}
BY_CODE = {v[0]: k for k, v in COMMANDS.items()}
HEAD = 0x1C                                    # commands start here; labels count from this place


def data_file(magic, body):
    return struct.pack("<4sIIHH4sI", magic, 0x0100FEFF, len(body) + 0x18, 16, 1, b"DATA", len(body) + 8) + body


def read_song(raw):
    """[(offset, name, operands)]; jumps hold offsets, notes are ("note", [key, velocity, length])."""
    if raw[:4] != b"SSEQ" or struct.unpack_from("<I", raw, 0x18)[0] != HEAD:
        raise SoundError("not a sequence")
    b, p, out = raw[HEAD:0x10 + struct.unpack_from("<I", raw, 0x14)[0]], 0, []

    def var():
        nonlocal p
        v = 0
        while True:
            v, more = v << 7 | b[p] & 127, b[p] & 128
            p += 1
            if not more:
                return v

    def num(size, signed=False):
        nonlocal p
        p += size
        return int.from_bytes(b[p - size:p], "little", signed=signed)

    while p < len(b):
        if len(b) - p < 4 and not any(b[p:]) and out and out[-1][1] in ("end", "return", "jump"):
            break                              # filled up to a multiple of 4
        at, code = p, b[p]
        p += 1
        if code < 128:
            out.append((at, "note", [code, num(1), var()]))
            continue
        if code not in BY_CODE:
            raise SoundError("command 0x%02X at 0x%X is not known" % (code, at))
        name = BY_CODE[code]
        kind = COMMANDS[name][1]
        out.append((at, name, {"": lambda: [], "var": lambda: [var()], "u8": lambda: [num(1)], "s8": lambda: [num(1, True)],
                               "s16": lambda: [num(2, True)], "u16": lambda: [num(2)], "label": lambda: [num(3)],
                               "track": lambda: [num(1), num(3)]}[kind]()))
    return out


def song_text(raw):
    song = read_song(raw)
    targets = {a[-1] for _, n, a in song if n in ("track", "jump", "call")}
    out = []
    for at, name, a in song:
        if at in targets:
            out.append("L%04X:" % at)
        if name == "note":
            out.append("    %-4s %d, %d" % (note_name(a[0]), a[1], a[2]))
        else:
            words = [str(x) for x in a]
            if name in ("track", "jump", "call"):
                words[-1] = "L%04X" % a[-1]
            elif name == "tracks":
                words = ["0x%04X" % a[0]]
            out.append(("    %-11s %s" % (name, ", ".join(words))).rstrip())
    return "\n".join(out) + "\n"


def song_bytes(rows, where):
    """rows: [(line number, text)] without comments."""
    out, labels, holes, bad = bytearray(), {}, [], []
    for n, text in rows:
        try:
            m = re.match(r"([A-Za-z_]\w*):$", text)
            if m:
                if m.group(1) in labels:
                    raise ValueError("label %s is there twice" % m.group(1))
                labels[m.group(1)] = len(out)
                continue
            name, _, rest = text.partition(" ")
            a = [x.strip() for x in rest.split(",")] if rest.strip() else []
            if name in COMMANDS:
                code, kind, lo, hi = COMMANDS[name]
                want = {"": 0, "track": 2}.get(kind, 1)
                if len(a) != want:
                    raise ValueError("%s takes %d operand(s), found %d" % (name, want, len(a)))
                out.append(code)
                if kind in ("track", "label"):
                    if kind == "track":
                        out.append(checks.number(a[0], "track", lo, hi))
                    holes.append((n, len(out), a[-1]))
                    out += bytes(3)
                elif kind:
                    v = checks.number(a[0], name, lo, hi)
                    out += varlen(v) if kind == "var" else (v & 0xFFFF).to_bytes(2, "little") if kind in ("s16", "u16") else bytes([v & 255])
                continue
            try:
                key = note_number(name)
            except ValueError:
                raise ValueError("'%s' is neither a command nor a note" % name) from None
            if len(a) != 2:
                raise ValueError("a note takes velocity and length, found %d operand(s)" % len(a))
            out += bytes([key, checks.number(a[0], "velocity", 0, 127)]) + varlen(checks.number(a[1], "length", 0, 0xFFFFFFF))
        except ValueError as e:
            bad.append("%s:%d: %s" % (where, n, e))
    for n, at, label in holes:
        if label not in labels:
            bad.append("%s:%d: there is no label %s" % (where, n, label))
        else:
            out[at:at + 3] = labels[label].to_bytes(3, "little")
    if not bad and (not rows or rows[-1][1].split()[0] not in ("end", "jump", "return")):
        bad.append("%s: the last line must be end, jump or return" % where)
    if bad:
        raise SoundError("\n".join(bad[:checks.MAX_ERRORS]))
    return data_file(b"SSEQ", struct.pack("<I", HEAD) + bytes(out) + bytes(-len(out) % 4))


# ---- instruments (SBNK)

KINDS = {"wave": 1, "square": 2, "noise": 3}
KIND_NAMES = {v: k for k, v in KINDS.items()}


def _voice(kind, b):
    wave, archive, root, a, d, s, r, pan = struct.unpack("<2H6B", b)
    if kind not in KIND_NAMES or archive:
        raise SoundError("instrument of type %d, archive %d" % (kind, archive))
    return (KIND_NAMES[kind], wave, root, a, d, s, r, pan)


def read_bank(raw):
    """{program: ("one", [voice]) / ("drums", low, [voice]) / ("split", [highest key], [voice])} and the number of programs."""
    count, out = struct.unpack_from("<I", raw, 0x38)[0], {}
    for i in range(count):
        kind, at = raw[0x3C + 4 * i], int.from_bytes(raw[0x3D + 4 * i:0x40 + 4 * i], "little")
        voices = lambda p, n: [_voice(struct.unpack_from("<H", raw, p + 12 * k)[0], raw[p + 12 * k + 2:p + 12 * k + 12])      # noqa: E731
                               for k in range(n)]
        if kind == 16:
            out[i] = ("drums", raw[at], voices(at + 2, raw[at + 1] - raw[at] + 1))
        elif kind == 17:
            tops = [k for k in raw[at:at + 8] if k]
            out[i] = ("split", tops, voices(at + 8, len(tops)))
        elif kind:
            out[i] = ("one", None, [_voice(kind, raw[at:at + 10])])
    at = lambda i: int.from_bytes(raw[0x3D + 4 * i:0x40 + 4 * i], "little")                    # noqa: E731
    return dict(sorted(out.items(), key=lambda x: at(x[0]))), count


def _voice_text(v):
    return "%-6s %3d  %-4s %3d %3d %3d %3d %3d" % (v[0], v[1], note_name(v[2]), *v[3:])


def bank_text(raw):
    bank, count = read_bank(raw)
    out = ["programs %d" % count]
    for i, (kind, keys, voices) in bank.items():
        if kind == "one":
            out.append("%d %s" % (i, _voice_text(voices[0])))
            continue
        out.append("%d %s" % (i, kind))
        for k, v in enumerate(voices):
            key = keys + k if kind == "drums" else keys[k]
            out.append("    %-4s %s" % (note_name(key), _voice_text(v)))
    return "\n".join(out) + "\n"


def _read_voice(w, waves):
    if len(w) != 8:
        raise ValueError("an instrument needs 8 values (kind, wave, note, attack, decay, sustain, release, pan), found %d" % len(w))
    if w[0] not in KINDS:
        raise ValueError("'%s' is not wave, square or noise" % w[0])
    top = {"wave": waves - 1, "square": 6, "noise": 0}[w[0]]
    if w[0] == "wave" and checks.integer(w[1], "wave") > top:
        raise ValueError("wave %s does not exist, the folder has %d (0 to %d)" % (w[1], waves, top))
    nums = [checks.number(x, n, 0, 127) for x, n in zip(w[3:], ("attack", "decay", "sustain", "release", "pan"))]
    return (w[0], checks.number(w[1], w[0], 0, top), note_number(w[2]), *nums)


def bank_bytes(rows, waves, where):
    bank, count, last, bad = {}, None, None, []
    for n, text in rows:
        w = text.split()
        try:
            if w[0] == "programs":
                count = checks.number(w[1] if len(w) == 2 else "", "programs", 1, 32768)
            elif w[0].isdigit():
                i = int(w[0])
                if i in bank:
                    raise ValueError("program %d is there twice" % i)
                if w[1:] in (["drums"], ["split"]):
                    last = bank[i] = (w[1], [], [], n)
                else:
                    bank[i], last = ("one", None, [_read_voice(w[1:], waves)], n), None
            elif last is None:
                raise ValueError("expected a program number, then an instrument, drums or split")
            else:
                key = note_number(w[0])
                if last[1] and (key != last[1][-1] + 1 if last[0] == "drums" else key <= last[1][-1]):
                    raise ValueError("the keys of drums follow one another" if last[0] == "drums" else "the keys must go up")
                if last[0] == "split" and (len(last[1]) == 8 or not key):
                    raise ValueError("a split has at most 8 parts, and its keys start at 1")
                last[1].append(key)
                last[2].append(_read_voice(w[1:], waves))
        except ValueError as e:
            bad.append("%s:%d: %s" % (where, n, e))
    if count is None:
        count = max(bank, default=0) + 1
    for i, b in bank.items():
        if i >= count:
            bad.append("%s:%d: program %d, but the file says there are %d programs" % (where, b[3], i, count))
        if not b[2]:
            bad.append("%s:%d: program %d has no instruments" % (where, b[3], i))
    if bad:
        raise SoundError("\n".join(bad[:checks.MAX_ERRORS]))
    body, start = bytearray(), 0x3C + 4 * count
    pack = lambda v: struct.pack("<2H6B", v[1], 0, *v[2:])                          # noqa: E731
    index = bytearray(4 * count)
    for i, (kind, keys, voices, _) in bank.items():                             # in the order of the text, as the original does
        code = KINDS[voices[0][0]] if kind == "one" else 16 if kind == "drums" else 17
        index[4 * i:4 * i + 4] = bytes([code]) + (start + len(body)).to_bytes(3, "little")
        if kind == "one":
            body += pack(voices[0])
        else:
            body += bytes([keys[0], keys[-1]]) if kind == "drums" else bytes(keys) + bytes(8 - len(keys))
            for v in voices:
                body += struct.pack("<H", KINDS[v[0]]) + pack(v)
    body += bytes(-(start + len(body)) % 4)
    return data_file(b"SBNK", bytes(32) + struct.pack("<I", count) + bytes(index + body))


# ---- recordings (SWAR, a list of SWAV)

STEPS = [7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 19, 21, 23, 25, 28, 31, 34, 37, 41, 45, 50, 55, 60, 66, 73, 80, 88, 97, 107, 118, 130,
         143, 157, 173, 190, 209, 230, 253, 279, 307, 337, 371, 408, 449, 494, 544, 598, 658, 724, 796, 876, 963, 1060, 1166, 1282,
         1411, 1552, 1707, 1878, 2066, 2272, 2499, 2749, 3024, 3327, 3660, 4026, 4428, 4871, 5358, 5894, 6484, 7132, 7845, 8630, 9493,
         10442, 11487, 12635, 13899, 15289, 16818, 18500, 20350, 22385, 24623, 27086, 29794, 32767]
MOVES = [-1, -1, -1, -1, 2, 4, 6, 8] * 2


def _tables():
    delta, after = [], []
    for i, s in enumerate(STEPS):
        row = []
        for c in range(16):
            d = (s >> 3) + (s >> 2) * (c & 1) + (s >> 1) * (c >> 1 & 1) + s * (c >> 2 & 1)
            row.append(-d if c & 8 else d)
        delta.append(row)
        after.append([min(88, max(0, i + m)) for m in MOVES])
    return delta, after


DELTA, AFTER = _tables()
Wave = collections.namedtuple("Wave", "samples rate loop")     # 16-bit samples; loop = first sample of the loop or None


def read_archive(raw):
    count = struct.unpack_from("<I", raw, 0x38)[0]
    at = list(struct.unpack_from("<%dI" % count, raw, 0x3C)) + [len(raw)]
    return [raw[a:b] for a, b in zip(at, at[1:])]


def archive_bytes(waves):
    index, at = [], 0x3C + 4 * len(waves)
    for w in waves:
        index.append(at)
        at += len(w)
    return data_file(b"SWAR", bytes(32) + struct.pack("<%dI" % (len(waves) + 1), len(waves), *index) + b"".join(waves))


def decode_wave(raw):
    kind, loops, rate, _, start, length = struct.unpack_from("<BBHHHI", raw)
    data = raw[12:12 + (start + length) * 4]
    if kind == 0:
        samples, per = [(v - 256 if v > 127 else v) << 8 for v in data], 4
    elif kind == 1:
        samples, per = list(struct.unpack("<%dh" % (len(data) // 2), data)), 2
    else:
        v, i = struct.unpack_from("<hB", data)
        samples, per = [], 8
        for byte in data[4:]:
            for c in (byte & 15, byte >> 4):
                v = min(32767, max(-32767, v + DELTA[i][c]))
                i = AFTER[i][c]
                samples.append(v)
        start -= 1
    return Wave(samples, rate, start * per if loops else None)


def _adpcm(samples, index):
    v = first = max(-32767, samples[0])
    i, out, codes, miss = index, bytearray(), [], 0
    for s in samples:
        step, d, c = STEPS[i], s - v, 0
        if d < 0:
            c, d = 8, -d
        if d >= step:
            c, d = c | 4, d - step
        if d >= step >> 1:
            c, d = c | 2, d - (step >> 1)
        if d >= step >> 2:
            c |= 1
        v = min(32767, max(-32767, v + DELTA[i][c]))
        i = AFTER[i][c]
        miss += (v - s) ** 2
        codes.append(c)
    for a, b in zip(codes[::2], codes[1::2]):
        out.append(a | b << 4)
    return struct.pack("<hBB", first, index, 0) + bytes(out), miss


def encode_wave(wave, kind=2):
    """SWAV bytes and a note or None.  A loop has to start and end on a whole word."""
    samples, rate, loop = list(wave.samples), wave.rate, wave.loop
    per, note = {1: 2, 2: 8}[kind], None
    if loop is not None:
        length = len(samples) - loop
        lead = -loop % per
        samples, loop = [0] * lead + samples, loop + lead
        if length % per:
            times = next(k for k in range(1, per + 1) if length * k % per == 0)
            if length * times <= 8000:
                samples += samples[loop:] * (times - 1)
            else:
                samples = samples[:len(samples) - length % per]
                note = "its loop was shortened by %d sample(s) to a multiple of %d" % (length % per, per)
    else:
        samples += [0] * (-len(samples) % per)
    if kind == 1:
        data, head = struct.pack("<%dh" % len(samples), *samples), 0
    else:
        start = samples[:256]
        data, head = _adpcm(samples, min(range(0, 89, 8), key=lambda i: _adpcm(start, i)[1]))[0], 1
    words, first = len(data) // 4, (loop // per + head if loop is not None else 0)
    if first > 65535:
        raise SoundError("the loop starts too late (sample %d)" % loop)
    return struct.pack("<BBHHHI", kind, loop is not None, rate, CLOCK // rate, first, words - first) + data, note


def wav_bytes(w, channels=1):
    data = struct.pack("<%dh" % len(w.samples), *w.samples)
    out = b"fmt " + struct.pack("<IHHIIHH", 16, 1, channels, w.rate, w.rate * 2 * channels, 2 * channels, 16)
    out += b"data" + struct.pack("<I", len(data)) + data
    if w.loop is not None:
        out += b"smpl" + struct.pack("<I9I6I", 60, 0, 0, 1000000000 // w.rate, 60, 0, 0, 0, 1, 0, 0, 0, w.loop, len(w.samples) - 1, 0, 0)
    return b"RIFF" + struct.pack("<I", len(out) + 4) + b"WAVE" + out


def read_wav(path):
    with open(path, "rb") as f:
        b = f.read()
    if b[:4] != b"RIFF" or b[8:12] != b"WAVE":
        raise SoundError("not a WAV file")
    parts, p = {}, 12
    while p + 8 <= len(b):
        size = struct.unpack_from("<I", b, p + 4)[0]
        parts.setdefault(b[p:p + 4], b[p + 8:p + 8 + size])
        p += 8 + size + (size & 1)
    if len(parts.get(b"fmt ", b"")) < 16 or b"data" not in parts:
        raise SoundError("a WAV file without sound")
    tag, ch, rate, _, _, bits = struct.unpack_from("<HHIIHH", parts[b"fmt "])
    if tag == 0xFFFE and len(parts[b"fmt "]) >= 26:
        tag = struct.unpack_from("<H", parts[b"fmt "], 24)[0]
    if tag != 1 or bits not in (8, 16, 24) or not ch:
        raise SoundError("save it as uncompressed 16-bit PCM (this is format %d with %d bits)" % (tag, bits))
    if not 1000 <= rate <= 65535:
        raise SoundError("%d samples per second; use 1000 to 65535" % rate)
    data, size = parts[b"data"], bits // 8
    data = data[:len(data) // (size * ch) * (size * ch)]
    if bits == 16:
        s = struct.unpack("<%dh" % (len(data) // 2), data)
    elif bits == 8:
        s = [(v - 128) << 8 for v in data]
    else:
        s = [int.from_bytes(data[i + 1:i + 3], "little", signed=True) for i in range(0, len(data), 3)]
    if ch > 1:
        s = [sum(s[i:i + ch]) // ch for i in range(0, len(s), ch)]
    if not s:
        raise SoundError("it holds no samples")
    loop, smpl = None, parts.get(b"smpl", b"")
    if len(smpl) >= 60 and struct.unpack_from("<I", smpl, 28)[0]:
        first, last = struct.unpack_from("<2I", smpl, 44)
        if not first <= last < len(s):
            raise SoundError("the loop (%d to %d) lies outside the %d samples" % (first, last, len(s)))
        loop, s = first, s[:last + 1]
    return Wave(list(s), rate, loop)


# ---- the archive (SDAT)

def grow(raw, new):
    """The archive with more songs.  new: [(song to copy, True for a copy of its instruments and recordings too)]"""
    ar = Archive(raw)
    info, files = bytearray(ar.raw[ar.info:ar.info + ar.u32(ar.info + 4)]), list(ar.files)
    rows = {0: [], 2: [], 3: []}                        # records to add, of songs, banks and wave archives

    def copy(file):
        files.append(files[file])
        return struct.pack("<H", len(files) - 1)
    for song, own in new:
        o, bank = ar.songs[song], ar.bank_of(song)
        rec = bytearray(ar.raw[o:o + 12])
        rec[0:2] = copy(ar.song_file(song))
        if own:
            rec[4:6] = struct.pack("<H", len(ar.banks) + len(rows[2]))
            b = bytearray(ar.raw[ar.banks[bank]:ar.banks[bank] + 12])
            w = bytearray(ar.raw[ar.archives[struct.unpack_from("<h", b, 4)[0]]:][:4])
            b[0:2], w[0:2] = copy(ar.bank_file(bank)), copy(ar.wave_file(bank))
            b[4:6] = struct.pack("<H", len(ar.archives) + len(rows[3]))
            rows[2].append(b)
            rows[3].append(w)
        rows[0].append(rec)
    for k, recs in rows.items():
        if recs:
            old = struct.unpack_from("<I", info, 8 + 4 * k)[0]
            offs = list(struct.unpack_from("<%dI" % struct.unpack_from("<I", info, old)[0], info, old + 4))
            info += bytes(-len(info) % 4)
            struct.pack_into("<I", info, 8 + 4 * k, len(info))
            at = len(info) + 4 + 4 * (len(offs) + len(recs))
            for r in recs:
                offs.append(at)
                at += len(r)
            info += struct.pack("<I%dI" % len(offs), len(offs), *offs) + b"".join(recs)
    struct.pack_into("<I", info, 4, len(info))
    fat = bytearray(ar.raw[ar.fat:ar.fat + 12]) + bytes(16 * len(files))
    struct.pack_into("<2I", fat, 4, len(fat), len(files))
    head = bytearray(ar.raw[ar.data:ar.data + 16])
    struct.pack_into("<I", head, 8, len(files))
    out = bytearray(ar.raw[:ar.info]) + info + fat
    data = len(out)
    struct.pack_into("<6I", out, 24, ar.info, len(info), ar.info + len(info), len(fat), data, 0)
    out += head
    for i, f in enumerate(files):
        out += bytes(-len(out) % 32)
        struct.pack_into("<2I", out, ar.info + len(info) + 12 + 16 * i, len(out), len(f))
        out += f
    out += bytes(-len(out) % 32)
    struct.pack_into("<I", out, 8, len(out))
    struct.pack_into("<I", out, 0x2C, len(out) - data)
    struct.pack_into("<I", out, data + 4, len(out) - data)
    return bytes(out)


NEW_SONG = re.compile(r"(\d{2,3})_(\w+)$")


def open_archive(raw, folder=FOLDER):
    """The archive, with the songs that sound/music/ adds after the last one of the game."""
    ar, new, names = Archive(raw), [], []
    for (kind, name), files in sorted(edited(folder).items(), key=lambda x: (len(x[0][1].split("_")[0]), x[0])):
        m = NEW_SONG.match(name)
        if kind != "music" or not m or int(m.group(1)) < SONGS:
            continue
        path = shown(os.path.join(folder, kind, name))
        if int(m.group(1)) != SONGS + len(new) or SONGS + len(new) >= MAX_SONGS:
            raise SoundError("%s: the next free number is %d%s" % (path, SONGS + len(new), "" if SONGS + len(new) < MAX_SONGS else ", but there is no room"))
        if m.group(2) in ar.names[0] + names:
            raise SoundError("%s: there is already a song or sound named %s" % (path, m.group(2)))
        bank = [t.split()[1] for _, t in lines(files["info.txt"]) if INFO.match(t) and t.startswith("bank")] if "info.txt" in files else []
        if len(bank) != 1 or bank[0] not in ar.names[0]:
            raise SoundError("%s: a new song needs an info.txt with `bank <song>`, a song of the game whose instruments it starts with" % path)
        new.append((ar.names[0].index(bank[0]), any(f == "bank.txt" or f.endswith(".wav") for f in files)))
        names.append(m.group(2))
    if new:
        size = ar.fat - ar.info + ar.data - ar.fat
        ar = Archive(grow(ar.raw, new), names)
        ar.room = MUSIC_HEAP - 32 - (ar.data - ar.info - size)         # the lists of songs and files take memory too
    return ar

class Archive:
    room = None

    def __init__(self, raw, new=()):
        self.raw, self.new = bytes(raw), list(new)              # new: names of songs added by grow()
        self.room = MUSIC_HEAP
        self.symb, _, self.info, _, self.fat, _, self.data, _ = struct.unpack_from("<8I", raw, 16)
        self.u32 = lambda o: struct.unpack_from("<I", self.raw, o)[0]
        self.info_edits = {}                                                    # offset -> bytes
        count = self.u32(self.fat + 8)
        self.places = [struct.unpack_from("<2I", raw, self.fat + 12 + 16 * i) for i in range(count)]
        self.original = [self.raw[a:a + n] for a, n in self.places]
        self.files = list(self.original)
        self.songs = [self._entry(0, i) for i in range(self.u32(self._list(self.info, 0)))]
        self.banks = [self._entry(2, i) for i in range(self.u32(self._list(self.info, 2)))]
        self.archives = [self._entry(3, i) for i in range(self.u32(self._list(self.info, 3)))]
        self.names = {k: [self._name(k, i) for i in range(self.u32(self._list(self.symb, k)))] for k in (0, 2)}
        self.names[0] += self.new
        self.owner = {}                                                         # bank number -> song whose folder holds it
        for i in range(len(self.songs)):
            self.owner.setdefault(self.bank_of(i), i)

    def _list(self, block, k):
        return block + self.u32(block + 8 + 4 * k)

    def _entry(self, k, i):
        return self.info + self.u32(self._list(self.info, k) + 4 + 4 * i)

    def _name(self, k, i):
        o = self.symb + self.u32(self._list(self.symb, k) + 4 + 4 * i)
        return self.raw[o:self.raw.index(b"\0", o)].decode("latin-1")

    def _u16(self, o):
        return struct.unpack("<H", self.info_edits.get(o, self.raw[o:o + 2]))[0]

    def bank_of(self, song):
        return self._u16(self.songs[song] + 4)

    def set_bank(self, song, bank):
        self.info_edits[self.songs[song] + 4] = struct.pack("<H", bank)

    def volume_of(self, song):
        return self.info_edits.get(self.songs[song] + 6, self.raw[self.songs[song] + 6:self.songs[song] + 7])[0]

    def set_volume(self, song, volume):
        self.info_edits[self.songs[song] + 6] = bytes([volume])

    def song_file(self, song):
        return self._u16(self.songs[song])

    def bank_file(self, bank):
        return self._u16(self.banks[bank])

    def wave_file(self, bank):
        n = struct.unpack_from("<4h", self.raw, self.banks[bank] + 4)
        if n[1:] != (-1, -1, -1):
            raise SoundError("bank %d uses several wave archives" % bank)
        return self._u16(self.archives[n[0]])

    def folder(self, song):
        return "music/%02d_%s" % (song - FIRST_SONG, self.names[0][song]) if song >= FIRST_SONG else \
            "effects/%03d_%s" % (song, self.names[0][song])

    def find(self, text):
        """20, 0x14, bm200, music/20_bm200 -> entry number"""
        text = text.strip("/").split("/")[-1]
        for i, n in enumerate(self.names[0]):
            if text in (n, self.folder(i).split("/")[1]):
                return i
        v = checks.number(text, "song", 0, len(self.songs) - FIRST_SONG - 1)
        return FIRST_SONG + v

    def memory(self, song):
        bank = self.bank_of(song)
        sizes = [len(self.files[f]) for f in (self.song_file(song), self.bank_file(bank), self.wave_file(bank))]
        return sum((n + 31) // 32 * 32 + 64 for n in sizes) + HEAP_EXTRA

    def build(self, always=False):
        if not always and not self.info_edits and all(a is b or a == b for a, b in zip(self.files, self.original)):
            return self.raw
        out = bytearray(self.raw[:self.places[0][0]])
        for i, f in enumerate(self.files):
            out += bytes(-len(out) % 32)
            struct.pack_into("<2I", out, self.fat + 12 + 16 * i, len(out), len(f))
            out += f
        out += bytes(max(0, -len(out) % 32) if len(self.raw) % 32 == 0 else 0)
        for o, b in self.info_edits.items():
            out[o:o + len(b)] = b
        struct.pack_into("<I", out, 8, len(out))
        struct.pack_into("<I", out, 0x2C, len(out) - self.data)
        struct.pack_into("<I", out, self.data + 4, len(out) - self.data)
        return bytes(out)


# ---- files

INFO = re.compile(r"^(volume|bank)\s+(\S+)$")


def lines(path):
    try:
        with open(path, encoding="utf-8-sig") as f:
            text = f.read()
    except UnicodeDecodeError:
        raise SoundError("%s: not saved as UTF-8 text" % shown(path)) from None
    rows = ((n, line.split(";")[0].strip()) for n, line in enumerate(text.splitlines(), 1))
    return [(n, t) for n, t in rows if t]


def shown(path):
    return checks.shown(path)


def info_text(ar, song):
    bank, owner = ar.bank_of(song), ar.owner[ar.bank_of(song)]
    L = ["volume %d" % ar.volume_of(song), "bank %s" % ar.names[0][owner]]
    if owner != song:
        L.append("; the instruments and recordings are in %s" % ar.folder(owner))
    others = [ar.names[0][i] for i in range(len(ar.songs)) if ar.bank_of(i) == bank and i != song]
    if others and owner == song:
        L.append("; also used by: " + " ".join(others))
    return "\n".join(L) + "\n"


def _export_one(job):
    song, folder, texts, mid, waves = job
    os.makedirs(folder, exist_ok=True)
    for name, text in texts.items():
        with open(os.path.join(folder, name), "w", encoding="utf-8") as f:
            f.write(text)
    with open(os.path.join(folder, "song.mid"), "wb") as f:
        f.write(mid)
    for i, w in enumerate(waves):
        with open(os.path.join(folder, "%02d.wav" % i), "wb") as f:
            f.write(wav_bytes(decode_wave(w)))
    return len(waves)


def export(ex="extracted", out=None):
    import midi
    out = out or os.path.join(ex, "sound")
    with open(os.path.join(ex, "data", FILE), "rb") as f:
        ar = Archive(f.read())
    jobs = []
    for i in range(len(ar.songs)):
        raw, bank = ar.files[ar.song_file(i)], ar.bank_of(i)
        texts = {"song.txt": "; %s\n" % ar.names[0][i] + song_text(raw), "info.txt": info_text(ar, i)}
        waves = []
        if ar.owner[bank] == i:
            texts["bank.txt"] = "; program  kind, wave, its note, attack, decay, sustain, release, pan\n" + bank_text(ar.files[ar.bank_file(bank)])
            waves = read_archive(ar.files[ar.wave_file(bank)])
        jobs.append((i, os.path.join(out, *ar.folder(i).split("/")), texts, midi.from_song(read_song(raw)), waves))
    import multiprocessing
    with multiprocessing.Pool() as pool:
        n = sum(pool.imap_unordered(_export_one, jobs, chunksize=4))
    print("wrote %d songs, %d sounds and %d recordings to %s" % (SONGS, FIRST_SONG, n, out))


def edited(folder=FOLDER):
    """{(music/effects, name): {file name: path}}"""
    out = {}
    for kind in ("music", "effects"):
        top = os.path.join(folder, kind)
        for name in sorted(os.listdir(top)) if os.path.isdir(top) else []:
            path = os.path.join(top, name)
            if os.path.isdir(path):
                out[kind, name] = {f: os.path.join(path, f) for f in sorted(os.listdir(path)) if not f.startswith(".")}
    return out


def apply_files(ar, folder=FOLDER, warnings=None):
    """Put the edited files into the archive. Returns the songs whose folders changed something."""
    warnings = [] if warnings is None else warnings
    errors, names, changed = [], {tuple(ar.folder(i).split("/")): i for i in range(len(ar.songs))}, set()
    jobs = []
    for key, files in edited(folder).items():
        if key not in names:
            errors.append("%s: there is no such song or sound; the names are those in extracted/sound/" % shown(os.path.join(folder, *key)))
            continue
        jobs.append((names[key], os.path.join(folder, *key), files))

    def step(path, work):
        try:
            return work()
        except SoundError as e:
            errors.append(str(e) if shown(path) in str(e) else "%s: %s" % (shown(path), e))
        except ValueError as e:
            errors.append("%s: %s" % (shown(path), e))

    for song, path, files in jobs:                                              # banks first: they decide who owns what
        if "info.txt" in files:
            p = files["info.txt"]
            for n, text in step(p, lambda: lines(p)) or []:
                m = INFO.match(text)
                at = "%s:%d" % (p, n)

                def setting():
                    if not m:
                        raise ValueError("write `volume 80` or `bank bm200`")
                    if m.group(1) == "volume":
                        v = checks.number(m.group(2), "volume", 0, 127)
                        if v != ar.volume_of(song):
                            ar.set_volume(song, v)
                            changed.add(song)
                    elif song < FIRST_SONG + SONGS:             # a new song has it since open_archive()
                        if m.group(2) not in ar.names[0]:
                            raise ValueError("there is no song or sound named %s" % m.group(2))
                        b = ar._u16(ar.songs[ar.names[0].index(m.group(2))] + 4) if ar.names[0].index(m.group(2)) != song else ar.bank_of(song)
                        if b != ar.bank_of(song):
                            ar.set_bank(song, b)
                            changed.add(song)
                step(at, setting)
    for song, path, files in jobs:
        waves = {f: p for f, p in files.items() if re.match(r"\d+\.wav$", f)}
        extra = set(files) - set(waves) - {"info.txt", "song.txt", "song.mid", "bank.txt"}
        if extra:
            errors.append("%s: not used by the build: %s" % (shown(path), ", ".join(sorted(extra))))
        if "song.txt" in files and "song.mid" in files:
            errors.append("%s: song.txt and song.mid are both there; keep the one you edited" % shown(path))
            continue
        src = files.get("song.txt") or files.get("song.mid")
        if src:
            def notes():
                if src.endswith(".txt"):
                    return song_bytes(lines(src), shown(src))
                import midi
                with open(src, "rb") as f:
                    text, told = midi.to_song(f.read())
                warnings.extend("%s: %s" % (shown(src), t) for t in told)
                return song_bytes([(n, x.strip()) for n, x in enumerate(text.splitlines(), 1)], shown(src))
            new = step(src, notes)
            if new and new != ar.files[ar.song_file(song)]:
                ar.files[ar.song_file(song)] = new
                changed.add(song)
        if not waves and "bank.txt" not in files:
            continue
        bank = ar.bank_of(song)
        if ar.owner.get(bank) != song:
            errors.append("%s: it plays the instruments of %s, so bank.txt and recordings belong into that folder"
                          % (shown(path), ar.folder(ar.owner[bank])))
            continue
        at = ar.wave_file(bank)
        have = read_archive(ar.files[at])
        for f, p in sorted(waves.items(), key=lambda x: int(x[0][:-4])):
            n = int(f[:-4])
            if n > len(have):
                errors.append("%s: the next free number is %02d" % (shown(p), len(have)))
                continue

            def record():
                w = read_wav(p)
                old = have[n] if n < len(have) else None
                if old and decode_wave(old) == w:
                    return old
                raw, told = encode_wave(w, 1 if old and old[0] == 1 else 2)
                if told:
                    warnings.append("%s: %s" % (shown(p), told))
                return raw
            new = step(p, record)
            if new:
                have[n:n + 1] = [new]
        if have != read_archive(ar.files[at]):
            ar.files[at] = archive_bytes(have)
            changed.add(song)
        if "bank.txt" in files:
            p = files["bank.txt"]
            new = step(p, lambda: bank_bytes(lines(p), len(have), shown(p)))
            if new and new != ar.files[ar.bank_file(bank)]:
                ar.files[ar.bank_file(bank)] = new
                changed.add(song)
    if not errors:
        errors += memory_errors(ar, changed, warnings)
    if errors:
        raise SoundError("\n".join(errors[:checks.MAX_ERRORS]) + "\n%d problem(s) in %s" % (len(errors), shown(folder)))
    return changed


def effect_size(ar, i):
    bank = ar.bank_of(i)
    return len(ar.files[ar.song_file(i)]) + len(ar.files[ar.bank_file(bank)]) + len(ar.files[ar.wave_file(bank)])


def memory_errors(ar, changed, warnings):
    out, touched = [], {ar.bank_of(s) for s in changed}
    for i in range(FIRST_SONG, len(ar.songs)):
        if i in changed or ar.bank_of(i) in touched:
            need = ar.memory(i)
            if need > ar.room:
                out.append("%s: song, instruments and recordings need %d bytes, the game has room for %d: shorten the recordings or lower "
                           "their samples per second" % (ar.folder(i), need, ar.room))
    for i in sorted(changed):
        if i < FIRST_SONG and effect_size(ar, i) > EFFECT_HEAP:
            out.append("%s: %d bytes; all sounds that are loaded share %d" % (ar.folder(i), effect_size(ar, i), EFFECT_HEAP))
        elif i < FIRST_SONG and effect_size(ar, i) > 65000:
            warnings.append("%s: %d bytes is a lot for a sound; all sounds that are loaded share 448 KB" % (ar.folder(i), effect_size(ar, i)))
    return out


def apply(rom, folder=FOLDER, warnings=None):
    if not edited(folder):
        return 0
    data = rom.file(FILE)
    try:
        ar = open_archive(data, folder)
        changed = apply_files(ar, folder, warnings)
    except SoundError as e:
        sys.exit(str(e))
    new = ar.build()
    if new != bytes(data):
        data[:] = new
    if ar.new:
        count = SONGS + len(ar.new)
        at = rom.add_extra(struct.pack("<%dh" % count, *(FIRST_SONG + i for i in range(count))))
        for addr in SONG_TABLE_WORDS:
            rom.patch_word(addr, at)
        for addr, code in SONG_COUNT_WORDS.items():
            rom.patch_word(addr, code | count)
        changed |= {FIRST_SONG + i for i in range(SONGS, count)}
    return len(changed)


# ---- names and uses

def file_name(kind, n):
    """bm200 or se106, the name the developers gave it; None if there is no such number."""
    if _file_names is None:
        with open(os.path.join(ROOT, "extracted", "data", FILE), "rb") as f:
            _set_names(Archive(f.read()).names[0])
    first, count = (FIRST_SONG, SONGS) if kind == "music" else (0, FIRST_SONG)
    return _file_names[first + n] if 0 <= n < count else None


_file_names = None


def _set_names(names):
    global _file_names
    _file_names = names


def parse_names(path=NAMES):
    """{("music" or "sound", number): name}"""
    out, rows = {}, checks.Rows(path)
    for n, words in rows:
        with rows.line(n):
            if len(words) < 3 or words[0] not in ("music", "sound"):
                raise ValueError("write `music <number> <name>` or `sound <number> <name>`")
            out[words[0], checks.number(words[1], words[0], 0, (SONGS if words[0] == "music" else FIRST_SONG) - 1)] = " ".join(words[2:])
    rows.done()
    return out


def describe(op, a, names):
    """What a script command plays, for the comments in data/scripts."""
    kind = {41: "music", 103: "music", 43: "sound", 44: "sound"}.get(op)
    v = a[0] if kind and a else None
    if v is None:
        return []
    if op == 41 and v in (-1, -2):
        return ["stop" if v == -1 else "music of the map"]
    stop = op == 43 and v >= 10000
    v -= 10000 * stop
    file = file_name(kind, v)
    if file is None:
        return []
    return [("stop " if stop else "") + file + (": " + names[kind, v] if (kind, v) in names else "")]


def doc(out=LIST):
    import flags
    import script_comments
    texts, names = script_comments.Names(), parse_names()
    uses = collections.defaultdict(lambda: collections.defaultdict(list))
    folder = os.path.join(ROOT, "data", "scripts")
    for name in sorted(os.listdir(folder)):
        if not re.match(r"\d{4}\.s$", name) or int(name[:4]) in flags.TEST_SCRIPTS:
            continue
        with open(os.path.join(folder, name), encoding="utf-8") as f:
            for line in f:
                m = flags.INSN.match(line.split(";")[0].rstrip())
                if m and int(m.group(1)) in (41, 43, 103) and m.group(2):
                    v = flags._int(m.group(2).split(",")[0].strip())
                    if v is not None and 0 <= v < 10000:
                        uses["sound" if m.group(1) == "43" else "music", v]["battle" if m.group(1) == "103" else "script"].append(name[:4])
    with open(os.path.join(ROOT, "data", "encounters.txt"), encoding="utf-8") as f:
        for line in f:
            w = line.split("#")[0].split()
            if w and w[0] == "map" and int(w[7], 0) >= 0:
                n = texts.places.records.get(int(w[1], 0), (0, -1))[1]
                uses["music", int(w[7], 0)]["map"].append((texts.text[1].get((3, n)) if n >= 0 else None) or "map " + w[1])
    L = ["# List of music and sounds", "",
         "Written by `make sound_list` from the files in `data/`, `extracted/` and `symbols/sounds.txt`. Do not edit it by hand. How to",
         "change them is in [sound](sound.md).", "",
         "The numbers behind the names are scripts (`data/scripts/`). The test menus of the developers (scripts 0002 to 0005) are left",
         "out. An empty row means that no script and no map plays it; the code of the game may still do so.", "",
         "## Music", "", "| Number | File | Name | Music of the maps | `music_play_41` | `battle_music_103` |", "|---|---|---|---|---|---|"]
    for n in range(SONGS):
        u = uses["music", n]
        L.append("| %d | %s | %s | %s | %s | %s |" % (n, file_name("music", n), flags.cell(names.get(("music", n), "")),
                                                     flags.few(u["map"], 6), flags.few(u["script"]), flags.few(u["battle"])))
    L += ["", "## Sounds", "", "| Number | File | Name | `sound_play_43` |", "|---|---|---|---|"]
    L += ["| %d | %s | %s | %s |" % (n, file_name("sound", n), flags.cell(names.get(("sound", n), "")), flags.few(uses["sound", n]["script"]))
          for n in range(FIRST_SONG)]
    with open(out, "w", encoding="utf-8") as f:
        f.write("\n".join(L) + "\n")
    print("wrote %s (%d songs, %d sounds)" % (shown(out), SONGS, FIRST_SONG))


def load(ex=None):
    """The archive with the edits of sound/"""
    with open(os.path.join(ex or os.path.join(ROOT, "extracted"), "data", FILE), "rb") as f:
        ar = open_archive(f.read())
    warnings = []
    changed = apply_files(ar, warnings=warnings)
    for w in warnings:
        print("WARNING: " + w, file=sys.stderr)
    return ar, changed


def main(argv):
    try:
        if argv[1:2] == ["export"]:
            export(*argv[2:4])
        elif argv[1:] == ["check"]:
            ar, changed = load()
            for i in sorted(changed):
                print("%s: %s" % (ar.folder(i), "%d of %d bytes" % (ar.memory(i), MUSIC_HEAP) if i >= FIRST_SONG
                                  else "%d bytes" % effect_size(ar, i)))
            print("%d edited song(s) and sound(s), no errors" % len(changed))
        elif argv[1:2] == ["doc"]:
            doc(*argv[2:3])
        elif argv[1:2] == ["play"] and len(argv) > 2:
            import sound_play
            sound_play.main(load()[0], argv[2:])
        else:
            sys.exit(__doc__)
    except ValueError as e:
        sys.exit(str(e))


if __name__ == "__main__":
    main(sys.argv)
