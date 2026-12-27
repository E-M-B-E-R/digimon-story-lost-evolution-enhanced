"""Render songs and sounds of sound.py to WAV files, close to what the console plays: `sound.py play <song>`.

An approximation for listening, not an exact copy: no limit of 16 voices, no reverb of a speaker, noise is plain random.
"""
import math
import os
import random
import sys

RATE, UPDATES = 32000, 192                    # samples per second; the sound driver changes volumes 192 times a second
STEP = RATE / UPDATES
SILENT = -92544                               # 1/128 of a tenth of a decibel, as in the driver
ATTACK = [0x00, 0x01, 0x05, 0x0E, 0x1A, 0x26, 0x33, 0x3F, 0x49, 0x54, 0x5C, 0x64, 0x6D, 0x74, 0x7B, 0x7F, 0x84, 0x89, 0x8F]
LEVEL = [SILENT] + [max(SILENT, round(400 * math.log10(i / 127)) * 128) for i in range(1, 128)]
FADE = 4                                      # seconds at the end of a song that repeats


def fall(v):
    return 0xFFFF if v == 127 else 0x3C00 if v == 126 else 2 * v + 1 if v < 50 else 0x1E00 // (126 - v)


def pulse(duty):
    return [-20000 if (i + duty + 1) % 8 else 20000 for i in range(8)] if duty == 0 else \
        [20000 if i >= 7 - duty else -20000 for i in range(8)]


class Player:
    def __init__(self, ar, number):
        import midi
        import sound
        self.sound, bank = sound, ar.bank_of(number)
        self.tracks = midi.tracks(sound.read_song(ar.files[ar.song_file(number)]))
        self.programs = sound.read_bank(ar.files[ar.bank_file(bank)])[0]
        self.raw = sound.read_archive(ar.files[ar.wave_file(bank)])
        self.waves, self.level = {}, LEVEL[ar.volume_of(number)]

    def voice(self, program, key):
        kind, keys, voices = self.programs.get(program, ("none", None, None))
        if kind == "one":
            return voices[0]
        if kind == "drums":
            return voices[key - keys] if 0 <= key - keys < len(voices) else None
        return next((v for top, v in zip(keys, voices) if key <= top), None) if kind == "split" else None

    def wave(self, kind, n):
        """(samples, rate, length of the loop or 0); a loop is written out until it is long enough to read a block from."""
        if (kind, n) not in self.waves:
            if kind == "wave":
                w = self.sound.decode_wave(self.raw[n])
                s, rate, loop = w.samples, w.rate, len(w.samples) - w.loop if w.loop is not None else 0
            else:
                rng = random.Random(1)
                s = pulse(n) if kind == "square" else [rng.choice((-20000, 20000)) for _ in range(32768)]
                rate, loop = 262 * 8, len(s)
            if loop:
                piece = s[-loop:]
                s = s + piece * (40000 // loop + 2)
            self.waves[kind, n] = (s, rate, loop)
        return self.waves[kind, n]

    def timeline(self, seconds):
        """All events in order of time: [(second, seconds per tick, track, name, operands)], and the length of the song."""
        ends = [t.loop[1] if t.loop else t.end for t in self.tracks]
        rows = []
        for n, t in enumerate(self.tracks):
            shift = 0
            size = t.loop[1] - t.loop[0] if t.loop else 0
            rows += [(tick, n, i, name, a) for i, (tick, name, a) in enumerate(t.events)]
            while size and shift < 200000:
                shift += size
                rows += [(tick + shift, n, i, name, a) for i, (tick, name, a) in enumerate(t.events) if tick >= t.loop[0]]
        rows.sort(key=lambda r: r[:3])
        out, now, last, tempo = [], 0.0, 0, 120
        length, stop = None, max(ends)
        for tick, n, _, name, a in rows:
            if length is None and tick >= stop:
                length = now + (stop - last) * 60 / tempo / 48
            now += (tick - last) * 60 / tempo / 48
            last = tick
            if now > seconds:
                break
            if name == "tempo":
                tempo = a[0]
            out.append((now, 60 / tempo / 48, n, name, a))
        return out, now if length is None else length

    def render(self, seconds):
        events, length = self.timeline(seconds)
        repeats = any(t.loop for t in self.tracks)
        total = min(seconds, length + (FADE if repeats else 0))
        n = int((total + (0 if repeats else 3)) * RATE)
        self.left, self.right = [0.0] * n, [0.0] * n
        state = [dict(volume=127, expression=127, pan=64, bend=0, bend_range=2, transpose=0, program=0, main_volume=127, mod_depth=0,
                      mod_speed=16, mod_type=0, mod_range=1, mod_delay=0, slide=0, slide_time=0, slide_from=60, sweep=0)
                 for _ in self.tracks]
        curves = [{k: ([0.0], [s[k]]) for k in ("volume", "expression", "pan", "bend", "bend_range", "mod_depth")} for s in state]
        notes = []
        for at, tick, n, name, a in events:
            s = state[n]
            if name == "note":
                key = min(127, max(0, a[0] + s["transpose"]))
                notes.append((at, a[2] * tick if a[2] else 60, n, key, a[1], dict(s)))
                s["slide_from"] = key
            else:
                s[name] = a[0]
                if name == "slide_from":
                    s["slide"] = 1
                if name in curves[n]:
                    curves[n][name][0].append(at)
                    curves[n][name][1].append(a[0])
        for note in notes:
            self.note(curves[note[2]], *note)
        if repeats and total > FADE:
            fade = FADE * RATE
            for side in (self.left, self.right):
                for i in range(1, fade + 1):
                    side[-i] *= i / fade
        else:
            end = max((i for side in (self.left, self.right) for i in range(len(side) - 1, -1, -1) if abs(side[i]) > 8), default=0) \
                if len(self.left) < 10 * RATE else len(self.left) - 1
            self.left, self.right = self.left[:end + 1], self.right[:end + 1]

    def note(self, curves, at, length, _, key, velocity, s):
        from bisect import bisect_right
        voice = self.voice(s["program"], key)
        if not voice:
            return
        kind, number, root, attack, decay, sustain, release, pan = voice
        data, rate, loop = self.wave(kind, number)
        level, fixed = SILENT, self.level + LEVEL[velocity] + LEVEL[s["main_volume"]]
        up, down, floor, off = ATTACK[127 - attack] if attack >= 109 else 255 - attack, fall(decay), LEVEL[sustain], fall(release)
        sweep, part = s["sweep"], 0
        if s["slide"]:
            sweep += (s["slide_from"] - key) * 64
        glide = s["slide_time"] ** 2 * abs(sweep) >> 11 if s["slide_time"] else int(length * UPDATES)
        phase, pos, start = 0, 0.0, int(at * RATE)
        mode, k = 0, 0
        read = lambda name, t: curves[name][1][bisect_right(curves[name][0], t) - 1]            # noqa: E731
        while True:
            t = at + k / UPDATES
            if mode < 3 and t >= at + length:
                mode = 3
            if mode == 0:
                level = level * up // 255 if up else 0
                if level > -128:
                    level, mode = 0, 1
            elif mode == 1:
                level = max(floor, level - down)
                mode = 2 if level == floor else 1
            elif mode == 3:
                level -= off
            if level <= SILENT and mode:
                return
            first, last = start + int(k * STEP), start + int((k + 1) * STEP)
            k += 1
            if last > len(self.left):
                return
            wobble = 0.0
            if s["mod_delay"] <= k:
                depth = read("mod_depth", t)
                if depth:
                    wobble = math.sin(phase * 2 * math.pi / 32768) * 127 * depth * s["mod_range"]
                    phase = (phase + s["mod_speed"] * 64) & 32767
            pitch = (key - root) + read("bend", t) * read("bend_range", t) / 128
            if sweep and part < glide:
                pitch += sweep * (glide - part) / glide / 64
                part += 1
            loud = fixed + level + LEVEL[read("volume", t)] + LEVEL[read("expression", t)]
            side = read("pan", t) + pan - 64
            if s["mod_type"] == 0:
                pitch += wobble / 256 / 64
            elif s["mod_type"] == 1:
                loud += wobble * 60 / 16384 * 128
            else:
                side += wobble / 256
            step = int(rate * 2 ** (pitch / 12) / RATE * 65536)
            count = last - first
            begin = int(pos * 65536)
            if not loop and begin + count * step >= len(data) << 16:
                count = max(0, ((len(data) << 16) - 1 - begin) // max(1, step) + 1)
            block = [data[i >> 16] for i in range(begin, begin + count * step, step)] if step and count else []
            pos += count * step / 65536
            if loop and pos >= len(data) - 1 - loop - STEP * 70:
                pos -= (int(pos) - (len(data) - loop * (40000 // loop + 3))) // loop * loop
            if loud > -72000:
                g = 10 ** (loud / 128 / 200)
                side = min(127, max(0, side)) / 127
                a, b = g * (1 - side) * 0.7, g * side * 0.7
                for buf, gain in ((self.left, a), (self.right, b)):
                    if gain > 1e-5:
                        old = buf[first:first + len(block)]
                        buf[first:first + len(block)] = [x + y * gain for x, y in zip(old, block)]
            if count < last - first:
                return

    def wav(self):
        mix = [0] * (2 * len(self.left))
        mix[::2] = [max(-32768, min(32767, int(x))) for x in self.left]
        mix[1::2] = [max(-32768, min(32767, int(x))) for x in self.right]
        return self.sound.wav_bytes(self.sound.Wave(mix, RATE, None), 2)


def _one(job):
    ar, number, out, seconds = job
    p = Player(ar, number)
    p.render(seconds)
    with open(out, "wb") as f:
        f.write(p.wav())
    return out, len(p.left) / RATE


class Plain:
    """What a Player needs of an Archive, small enough to hand to another process."""

    def __init__(self, ar, number):
        bank = ar.bank_of(number)
        self.files = [ar.files[f] for f in (ar.song_file(number), ar.bank_file(bank), ar.wave_file(bank))]
        self.volume = ar.volume_of(number)

    bank_of = lambda self, n: 0                                                                   # noqa: E731
    song_file = lambda self, n: 0                                                                 # noqa: E731
    bank_file = lambda self, n: 1                                                                 # noqa: E731
    wave_file = lambda self, n: 2                                                                 # noqa: E731
    volume_of = lambda self, n: self.volume                                                       # noqa: E731


def main(ar, args):
    import multiprocessing
    import sound
    names = [a for a in args[1:] if a.endswith(".wav")]
    seconds = next((sound.checks.number(a, "seconds", 1, 900) for a in args[1:] if a not in names), 180)
    wanted = range(sound.FIRST_SONG, len(ar.songs)) if args[0] == "all" else [ar.find(args[0])]
    folder = os.path.join(ROOT, "build", "sound")
    jobs = []
    for n in wanted:
        out = names[0] if names and args[0] != "all" else os.path.join(folder, ar.folder(n).split("/")[1] + ".wav")
        os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
        jobs.append((Plain(ar, n), n, out, seconds))
    with multiprocessing.Pool(min(len(jobs), max(1, (os.cpu_count() or 2) // 2))) as pool:
        for out, length in pool.imap(_one, jobs):
            print("%s  %d:%04.1f" % (sound.shown(out), length // 60, length % 60))
            sys.stdout.flush()


HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
