"""Checks shared by the build tools: is this the right ROM, and are the numbers in data/*.txt ones the game can use.

    rows = checks.Rows(path)                    # a table of number rows
    for n, words in rows:                       # words without the comment
        with rows.line(n):                      # collects a ValueError as "file:line: message"
            v = checks.number(words[1], "level", 1, 99)
    rows.done()                                 # stops the build if anything was wrong, with every bad line listed

Only the Python standard library: tools/nds.py runs before `make setup`.
"""
import contextlib
import hashlib
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MAX_ERRORS = 20
SPECIES, ITEMS, FLAGS = 376, 953, 5000     # ids run from 0 to one less
MAX_LEVEL = 99


def _with_new(stem, word, count):
    """How many records there are, with those that data/<stem>.txt adds."""
    try:
        with open(os.path.join(ROOT, "data", stem + ".txt"), encoding="utf-8", errors="replace") as f:
            return max([count] + [int(n) + 1 for n in re.findall(r"^%s[ \t]+(\d{1,5})\b" % word, f.read(), re.M)])
    except OSError:
        return count


ENEMIES = _with_new("enemies", "enemy", 582)
MAP_ROWS = _with_new("maps", "map", 262)
STAGES = _with_new("encounters", "stage", 113)


def read_rom(path):
    """The bytes of the original ROM.  Stops with an explanation if the file is another one."""
    try:
        with open(path, "rb") as f:
            data = f.read()
    except OSError as e:
        sys.exit("cannot read the ROM %s: %s\nCopy your English-patched ROM here under that name, or name it: "
                 "make ROM=/path/to/rom.nds" % (path, e.strerror))
    with open(os.path.join(ROOT, "rom.sha1")) as f:
        want = f.read().split()[0].lower()
    have = hashlib.sha1(data).hexdigest()
    if have != want:
        if data[0x0C:0x10] != b"BLEJ":
            why = "It is not Digimon Story: Lost Evolution (game code %s, expected BLEJ)." % (
                data[0x0C:0x10].decode("ascii", "replace") if len(data) >= 0x10 else "missing")
        else:
            why = ("It is the right game, but another version of it: for example without the English patch, with another\n"
                   "version of the patch, trimmed, or already changed by a hack.")
        sys.exit("%s is not the ROM this project is made for.\n%s\n  SHA-1 of your file: %s\n  expected:           %s"
                 % (path, why, have, want))
    return data


def shown(path):
    path = os.path.abspath(path)
    return os.path.relpath(path) if path.startswith(os.getcwd() + os.sep) else path


def integer(text, what):
    try:
        return int(text, 0)
    except ValueError:
        raise ValueError("%s: '%s' is not a number" % (what, text)) from None


def number(text, what, lo, hi, none=None):
    """The value of `text`, from lo to hi; `none` is one more value that is allowed and means "nothing"."""
    v = integer(text, what)
    if v != none and not lo <= v <= hi:
        raise ValueError("%s %d is out of range (%d to %d%s)" % (
            what, v, lo, hi, "" if none is None else ", or %d for none" % none))
    return v


def columns(words, names):
    if len(words) != len(names):
        raise ValueError("expected %d values (%s), found %d" % (len(names), ", ".join(names), len(words)))


class Rows:
    def __init__(self, path):
        self.path, self.bad, self.seen = shown(path), [], {}
        try:
            with open(path, encoding="utf-8-sig") as f:
                self.lines = f.read().split("\n")
        except UnicodeDecodeError as e:
            sys.exit("%s: not saved as UTF-8 text (byte %d); choose UTF-8 in your editor" % (self.path, e.start))

    def __iter__(self):
        for n, line in enumerate(self.lines, 1):
            words = line.split("#")[0].split()
            if words:
                yield n, words

    @contextlib.contextmanager
    def line(self, n):
        try:
            yield
        except ValueError as e:
            self.error(n, e)

    def error(self, n, message):
        self.bad.append("%s:%d: %s" % (self.path, n, message))

    def once(self, n, key, what):
        """Two rows for the same thing: the second would silently win."""
        if key in self.seen:
            raise ValueError("%s is already on line %d" % (what, self.seen[key]))
        self.seen[key] = n

    def done(self):
        if self.bad:
            more = len(self.bad) - MAX_ERRORS
            sys.exit("\n".join(self.bad[:MAX_ERRORS] + (["... and %d more" % more] if more > 0 else [])))


if __name__ == "__main__":          # checks.py <file>: is it exactly the original ROM?
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    read_rom(sys.argv[1])
    print("%s: OK" % sys.argv[1])
