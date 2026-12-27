"""Songs of sound.py <-> MIDI files.

48 ticks are a quarter note, MIDI channel n is track n.  Programs, volume, pan, expression, pitch bend and its range,
modulation and slides are normal MIDI events.  Everything MIDI has no event for is a text event with the line of song.txt,
such as `attack 120`, so that nothing gets lost.  A loop is a pair of markers, loopStart and loopEnd.
"""
import collections
import struct

QUARTER = 48
BAR = 4 * QUARTER
CONTROLS = {"volume": 7, "pan": 10, "expression": 11, "mod_depth": 1, "slide_time": 5}
BY_CONTROL = {v: k for k, v in CONTROLS.items()}
FLOW = ("track", "tracks", "jump", "call", "return", "end", "repeat", "repeat_end", "rest")
Track = collections.namedtuple("Track", "number events loop end")   # events: (tick, name, operands); loop: (from, to) or None

STARTS, ENDS = ("loopstart", "["), ("loopend", "]")


def tracks(song):
    """Follow every track of sound.read_song from its start to its end or to the jump back."""
    index = {at: i for i, (at, _, _) in enumerate(song)}
    todo, out = [(0, 0)], []
    while todo:
        number, start = todo.pop(0)
        i, time, stack, seen, events, loop, wait = index[start], 0, [], {}, [], None, False
        while len(events) < 200000:
            at, name, a = song[i]
            if not stack:
                seen[at] = time
            i += 1
            if name == "rest":
                time += a[0]
            elif name == "track":
                todo.append((a[0], a[1]))
            elif name == "call":
                stack.append(i)
                i = index[a[0]]
            elif name == "return" and stack:
                i = stack.pop()
            elif name == "jump":
                if a[0] in seen and not stack:
                    loop = (seen[a[0]], time) if time > seen[a[0]] else None
                    break
                i = index[a[0]]
            elif name in ("end", "return"):
                break
            elif name == "note_wait":
                wait = bool(a[0])
                events.append((time, name, a))
            elif name not in ("tracks", "repeat", "repeat_end"):
                events.append((time, name, a))
                if name == "note" and wait:
                    time += a[2]
        out.append(Track(number, events, loop, time))
    return sorted(out)


# ---- writing

def _var(n):
    out = [n & 127]
    while n > 127:
        n >>= 7
        out.append(n & 127 | 128)
    return bytes(reversed(out))


def _meta(kind, data):
    return bytes([255, kind]) + _var(len(data)) + data


def from_song(song):
    """The MIDI file of a song from sound.read_song."""
    import sound
    parts = tracks(song)
    out = struct.pack(">4sIHHH", b"MThd", 6, 1, len(parts), QUARTER)
    for t in parts:
        ch, events = t.number, []                                # (tick, 0 note off / 1 other / 2 end, order, bytes)
        put = lambda tick, data, rank=1: events.append((tick, rank, len(events), data))      # noqa: E731
        put(0, _meta(0x20, bytes([ch])))
        for tick, name, a in t.events:
            if t.loop and tick == t.loop[0] and not any(e[3] == _meta(6, b"loopStart") for e in events):
                put(tick, _meta(6, b"loopStart"))
            if name == "note":
                key, velocity, length = a
                if length and velocity:
                    put(tick, bytes([0x90 | ch, key, velocity]))
                    put(tick + length, bytes([0x80 | ch, key, 0]), 0)
                else:
                    put(tick, _meta(1, ("%s %d, %d" % (sound.note_name(key), velocity, length)).encode()))
            elif name == "tempo":
                put(tick, _meta(0x51, round(60000000 / a[0]).to_bytes(3, "big")))
            elif name == "program" and a[0] < 128:
                put(tick, bytes([0xC0 | ch, a[0]]))
            elif name == "bend":
                v = 8192 + a[0] * 64
                put(tick, bytes([0xE0 | ch, v & 127, v >> 7]))
            elif name == "bend_range":
                put(tick, bytes([0xB0 | ch, 101, 0, 0, 0xB0 | ch, 100, 0, 0, 0xB0 | ch, 6, a[0]]))
            elif name == "slide":
                put(tick, bytes([0xB0 | ch, 65, 127 * a[0]]))
            elif name in CONTROLS and a[0] < 128:
                put(tick, bytes([0xB0 | ch, CONTROLS[name], a[0]]))
            else:
                put(tick, _meta(1, ("%s %d" % (name, a[0])).encode()))
        if t.loop:
            if not any(e[3] == _meta(6, b"loopStart") for e in events):
                put(t.loop[0], _meta(6, b"loopStart"))
            put(t.loop[1], _meta(6, b"loopEnd"))
        put(max(t.end, max(e[0] for e in events)), _meta(0x2F, b""), 2)
        body, now = bytearray(), 0
        for tick, _, _, data in sorted(events):
            body += _var(tick - now) + data
            now = tick
        out += b"MTrk" + struct.pack(">I", len(body)) + bytes(body)
    return out


# ---- reading

def read(data):
    """(ticks per quarter, [[(tick, status, bytes)] per track]); meta events have the status 0xFF00 + kind."""
    from sound import SoundError
    if data[:4] != b"MThd" or len(data) < 14:
        raise SoundError("not a MIDI file")
    size, kind, count, division = struct.unpack_from(">IHHH", data, 4)
    if division & 0x8000 or kind > 1 or not division:
        raise SoundError("save it as MIDI type 0 or 1 with ticks per quarter note")
    p, out = 8 + size, []

    def var():
        nonlocal p
        v = 0
        while True:
            v, more = v << 7 | data[p] & 127, data[p] & 128
            p += 1
            if not more:
                return v

    try:
        while p + 8 <= len(data):
            magic, end = data[p:p + 4], p + 8 + struct.unpack_from(">I", data, p + 4)[0]
            p += 8
            if magic != b"MTrk":
                p = end
                continue
            tick, status, events = 0, 0, []
            while p < end:
                tick += var()
                if data[p] >= 0x80:
                    status = data[p]
                    p += 1
                if status == 0xFF:
                    what = data[p]
                    p += 1
                    n = var()
                    events.append((tick, 0xFF00 | what, data[p:p + n]))
                    p += n
                elif status in (0xF0, 0xF7):
                    n = var()
                    p += n
                elif status < 0x80:
                    raise SoundError("damaged MIDI file (track %d)" % (len(out) + 1))
                else:
                    n = 1 if status & 0xF0 in (0xC0, 0xD0) else 2
                    events.append((tick, status, data[p:p + n]))
                    p += n
            p = end
            out.append(events)
    except IndexError:
        raise SoundError("the MIDI file ends too early") from None
    return division, out


def _command(text):
    """A line of song.txt in a text event, or None if it is something else."""
    import sound
    text = text.strip()
    name = text.split(" ")[0]
    if name in FLOW:
        return None
    try:
        sound.song_bytes([(1, text), (2, "end")], "")
    except ValueError:
        return None
    return text


def to_song(data):
    """(song.txt, warnings) of a MIDI file."""
    import sound
    division, parts = read(data)
    scale = lambda t: (t * QUARTER * 2 + division) // (2 * division)                         # noqa: E731
    lines, loops, common, told = collections.defaultdict(list), {}, {}, collections.Counter()
    end, spare = 0, []                                                 # spare: tempo and text of a track without a channel
    for events in parts:
        used = [s & 15 for _, s, _ in events if s < 0xF0]
        first = next((b[0] & 15 for _, s, b in events if s == 0xFF20 and b), None)
        home = first if first is not None else used[0] if used else None
        starts, rpn = collections.defaultdict(list), {}
        for tick, status, b in events:
            t = scale(tick)
            kind, ch = status & 0xF0, status & 15
            if status >= 0xFF00:
                what, put = status & 255, (lines[home] if home is not None else spare).append
                if what == 0x51 and len(b) == 3:
                    bpm = round(60000000 / max(1, int.from_bytes(b, "big")))
                    if not 1 <= bpm <= 1023:
                        raise sound.SoundError("tempo %d is out of range (1 to 1023)" % bpm)
                    put((t, "tempo %d" % bpm))
                elif 1 <= what <= 7:
                    text = b.decode("latin-1").strip()
                    if text.lower() in STARTS + ENDS:
                        (loops.setdefault(home, {}) if home is not None else common)[text.lower() in ENDS] = t
                        end = max(end, t)
                    elif _command(text):
                        put((t, _command(text)))
                elif what == 0x2F and any(s < 0xFF00 for _, s, _ in events):
                    end = max(end, t)
                continue
            put = lines[ch].append
            if kind == 0x90 and b[1]:
                starts[ch, b[0]].append((t, b[1], len(lines[ch])))
                put(None)
            elif kind in (0x80, 0x90):
                if starts[ch, b[0]]:
                    at, velocity, place = starts[ch, b[0]].pop(0)
                    lines[ch][place] = (at, "%s %d, %d" % (sound.note_name(b[0]), velocity, max(1, t - at)))
                    end = max(end, at + 1)
            elif kind == 0xC0:
                put((t, "program %d" % b[0]))
            elif kind == 0xE0:
                put((t, "bend %d" % max(-128, min(127, round(((b[1] << 7 | b[0]) - 8192) / 64)))))
            elif kind == 0xB0:
                if b[0] in (100, 101):
                    rpn[ch, b[0]] = b[1]
                elif b[0] == 6 and (rpn.get((ch, 101)), rpn.get((ch, 100))) == (0, 0):
                    put((t, "bend_range %d" % b[1]))
                elif b[0] == 65:
                    put((t, "slide %d" % (b[1] >= 64)))
                elif b[0] in BY_CONTROL:
                    put((t, "%s %d" % (BY_CONTROL[b[0]], b[1])))
                elif b[0] not in (38, 120, 121, 123):
                    told["controller %d" % b[0]] += 1
            elif kind in (0xA0, 0xD0):
                told["key pressure"] += 1
        open_notes = sum(len(v) for v in starts.values())
        if open_notes:
            told["note without an end"] += open_notes
    for k in list(lines):
        lines[k] = [e for e in lines[k] if e]
        if not lines[k]:
            del lines[k]
    if not lines:
        raise sound.SoundError("the MIDI file has no notes")
    lines[0] = spare + lines.get(0, [])
    warnings = ["%d x %s: the game has no such thing, left out" % (n, k) for k, n in sorted(told.items())]
    late = 0
    chunks = {}
    for ch in sorted(lines):
        ev = sorted(lines[ch], key=lambda e: e[0])
        loop = loops.get(ch) or common or (loops[min(loops)] if loops else {})
        if False not in loop and True not in loop:
            start, stop = None, max([end] + [e[0] for e in ev])
        else:
            start, stop = loop.get(False, 0), loop.get(True, end)
            if stop <= start:
                raise sound.SoundError("the loop ends at tick %d, before it starts at %d" % (stop, start))
            late += sum(e[0] > stop for e in ev)
        chunks[ch] = _cut(ev, start, stop)
    if late:
        warnings.append("%d event(s) after loopEnd are left out" % late)
    return _write(chunks), warnings


def _cut(events, start, stop):
    """Split a track into bars: [("loop", None) or ("bar", lines)], with rests in place of the times."""
    edges = sorted({t for t in range(0, stop + 1, BAR)} | {stop} | ({start} if start is not None else set()))
    out, i = [], 0
    if not any(t == 0 and text.startswith("note_wait") for t, text in events):
        out.append(("bar", ["note_wait 0"]))
    for a, b in zip(edges, edges[1:] + [None]):
        if a == start:
            out.append(("loop", None))
        if b is None:
            if start is None:                                                    # what happens at the very end
                out.append(("bar", [text for t, text in events[i:] if t == stop]))
            break
        now, lines = a, []
        while i < len(events) and events[i][0] < b:
            t, text = events[i]
            if t > now:
                lines.append("rest %d" % (t - now))
                now = t
            lines.append(text)
            i += 1
        lines.append("rest %d" % (b - now))
        out.append(("bar", lines))
    out.append(("jump" if start is not None else "end", None))
    return out


def _write(chunks):
    """song.txt; a bar that is played again becomes a call."""
    count = collections.Counter(tuple(x) for c in chunks.values() for kind, x in c if kind == "bar")
    shared = {x: "B%d" % n for n, x in enumerate((x for x, k in count.items() if k > 1 and len(x) > 2 + (k == 2)), 1)}
    out = ["    tracks 0x%04X" % sum(1 << ch for ch in chunks)]
    out += ["    track %d, T%d" % (ch, ch) for ch in sorted(chunks) if ch]
    for ch in sorted(chunks):
        out.append("T%d:" % ch)
        rest = 0

        def flush():
            nonlocal rest
            if rest:
                out.append("    rest %d" % rest)
            rest = 0
        for kind, x in chunks[ch]:
            if kind == "bar" and len(x) == 1 and x[0].startswith("rest "):
                rest += int(x[0][5:])
                continue
            flush()
            if kind == "loop":
                out.append("T%d_loop:" % ch)
            elif kind == "jump":
                out.append("    jump T%d_loop" % ch)
            elif kind == "end":
                out.append("    end")
            elif tuple(x) in shared:
                out.append("    call %s" % shared[tuple(x)])
            else:
                out += ["    " + line for line in x]
    for x, label in shared.items():
        out += [label + ":"] + ["    " + line for line in x] + ["    return"]
    return "\n".join(line for line in out) + "\n"
