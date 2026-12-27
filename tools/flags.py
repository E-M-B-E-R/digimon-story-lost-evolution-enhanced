#!/usr/bin/env python3
"""Where the game uses its 5000 event flags.

  flags.py <flag> [<flag> ...]    what is known about a flag and every place that uses it
  flags.py find <word>            flags with this word in their name
  flags.py free [count]           ranges nothing in the game uses, at least [count] long (default 20)
  flags.py doc [out.md]           write docs/flag_list.md (or `make flags`)

Reads your data/ files, the quest records of extracted/ and the names in symbols/flags.txt.  Flags the code uses
by number are known from that file, so a flag your own code uses needs a line there to count as used.
Scripts 0002 to 0005 are the test menus of the developers.  They set hundreds of flags to jump into the story and are
counted as uses, but left out of the list.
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

NAMES = os.path.join(ROOT, "symbols", "flags.txt")
LIST = os.path.join(ROOT, "docs", "flag_list.md")
TEST_SCRIPTS = (2, 3, 4, 5)
AREAS, AREA_OPEN, AREA_NEW, PORT_TEXT = 26, 300, 330, 23      # area n: flags 300+n and 330+n, name = message 0:(23+n)
QUEST_REC, QUEST_COUNT = 0x108, 52
INSN = re.compile(r"^\s+(?:\w*_|op)(\d+)(?:\s+(.*))?$")
VERBS = {45: "set", 46: "clear", 47: "test", 48: "test", 49: "test", 192: "test"}
ENDS = (0, 7, 10)                                             # exit, ret, goto: the end of a piece of script

Use = collections.namedtuple("Use", "kind verb where line hint")     # kind: script, quest, encounter, item


def _int(tok):
    try:
        return int(tok, 0)
    except ValueError:
        return None


def script_flags(op, a):
    """The flags one script command uses; `a` holds ints, or None for variables and labels."""
    if op in (45, 46, 192):
        got = a[:1]
    elif op == 47:
        got = a[1:2]
    elif op in (48, 49):                                      # label, count, then (flag, value) pairs
        got = a[2::2]
    else:
        got = []
    return got


def parse_names(path=NAMES):
    out = {}
    if not os.path.exists(path):
        return out
    rows = checks.Rows(path)
    for n, words in rows:
        with rows.line(n):
            if len(words) < 2:
                raise ValueError("write <flag> <name>")
            lo, _, hi = words[0].partition("-")
            lo = checks.number(lo, "flag", 0, checks.FLAGS - 1)
            hi = checks.number(hi, "flag", lo, checks.FLAGS - 1) if hi else lo
            for f in range(lo, hi + 1):
                out[f] = " ".join(words[1:])
    rows.done()
    return out


class Flags:
    def __init__(self, texts, scripts=None, ex=None):
        """texts: a script_comments.Names; scripts: a folder, or a dict of script number -> text"""
        self.texts = texts
        self.ex = ex or os.path.join(ROOT, "extracted")
        self.hand = parse_names()
        self.names, self.uses = {}, collections.defaultdict(list)
        self._areas()
        self._quests()
        self._items()
        self._encounters()
        self._scripts(scripts or os.path.join(ROOT, "data", "scripts"))
        self.names.update(self.hand)

    def name(self, f):
        return self.names.get(f) if f is not None else None

    def _areas(self):
        for n in range(AREAS):
            port = self.texts.text[1].get((0, PORT_TEXT + n)) or "area %d" % n
            self.names[AREA_OPEN + n] = "area %d open: %s" % (n, port)
            self.names[AREA_NEW + n] = "area %d is new: %s" % (n, port)

    def _quests(self):
        path = os.path.join(self.ex, "pak", "SUBQUEST", "0000.bin")
        with open(path, "rb") as f:
            data = f.read()
        for q in range(QUEST_COUNT):
            rec = data[q * QUEST_REC:(q + 1) * QUEST_REC]
            word = lambda off: struct.unpack_from("<i", rec, off)[0]      # noqa: E731
            title = " ".join((self.texts.text[1].get((12, word(0))) or "?").split())
            steps = [word(0xE8 + 4 * i) for i in range(8)]
            what = [(word(0x30), "accepted"), (word(0x34), "started"), (word(0x38), "finished")]
            known = {f for f, _ in what}
            what += [(f, "step %d done" % (i + 1)) for i, f in enumerate(steps) if f not in known]
            what += [(word(0x5C + 4 * i), "") for i in range(16)]
            for f, state in what:
                if f >= 0:
                    self.uses[f].append(Use("quest", "", "quest %d" % q, 0, state))
                    if state:
                        self.names.setdefault(f, "quest %d %s: %s" % (q, state, title))
            for off, why in ((0xA0, "needed for"), (0xA4, "needed for"), (0xAC, "shows")):
                if word(off) >= 0:
                    self.uses[word(off)].append(Use("quest", "test", "quest %d" % q, 0, why))

    def _items(self):
        path = os.path.join(ROOT, "data", "item_effects.txt")
        with open(path, encoding="utf-8") as f:
            text = f.read()
        for m in re.finditer(r"^key_item \d+[ \t]*#[ \t]*(\d+)[^\n]*\n[ \t]+event_flag[ \t]+(\S+)", text, re.M):
            item, f = int(m.group(1)), _int(m.group(2))
            if f is not None and f >= 0:
                self.uses[f].append(Use("item", "", "item %d" % item, 0, ""))
                self.names.setdefault(f, "has the Key Item %s" % (self.texts.item(item) or item))

    def _encounters(self):
        path, stage = os.path.join(ROOT, "data", "encounters.txt"), None
        with open(path, encoding="utf-8") as f:
            for n, line in enumerate(f, 1):
                w = line.split("#")[0].split()
                if not w:
                    continue
                if w[0] == "stage":
                    stage = w[1]
                elif w[0] == "map":
                    self._cond(w[13:15], "map %s" % w[1], n)
                elif w[0] != "drop":
                    self._cond(w[1:5], "stage %s" % stage, n)

    def _cond(self, words, where, n):
        for w in words:
            v = _int(w)
            if v is not None and v not in (-1, 0):
                self.uses[abs(v)].append(Use("encounter", "test", where, n, "set" if v > 0 else "clear"))

    def _scripts(self, folder):
        if isinstance(folder, dict):                          # script number -> text
            for n in sorted(folder):
                self._script(n, folder[n].splitlines())
            return
        for name in sorted(os.listdir(folder)):
            if re.match(r"\d{4}\.s$", name):
                with open(os.path.join(folder, name), encoding="utf-8") as f:
                    self._script(int(name[:4]), f.read().splitlines())

    def _script(self, script, lines):
        piece = []
        for n, line in enumerate(lines, 1):
            m = INSN.match(line.split(";")[0].rstrip())
            if not m:
                continue
            op = int(m.group(1))
            piece.append((n, op, [_int(t.strip()) for t in (m.group(2) or "").split(",")]))
            if op in ENDS:
                self._piece(script, piece)
                piece = []
        self._piece(script, piece)

    def _piece(self, script, piece):
        """One run of commands up to its end: note the flags, and name one that goes with a chest or a door."""
        got = [self.texts.item(a[0]) for _, op, a in piece if op == 121 and len(a) == 2 and (a[1] or 0) > 0]
        keys = [self.texts.item(a[1]) for _, op, a in piece if op == 141 and len(a) == 3]
        sets = {a[0] for _, op, a in piece if op == 45}
        skill = any(op == 136 for _, op, _ in piece)
        for i, (n, op, a) in enumerate(piece):
            for f in script_flags(op, a):
                if f is None:
                    continue
                hint = ""
                if op == 45:
                    say = next((x[2] for _, o, x in piece[i:] if o == 93 and len(x) == 3 and x[2] is not None), None)
                    hint = self.texts.message(3, say) or ""
                self.uses[f].append(Use("script", VERBS[op], script, n, " ".join(hint.split())))
        if script in TEST_SCRIPTS or len(sets) != 1 or None in sets:
            return
        f = sets.pop()
        if got and all(got) and not keys:
            self.names.setdefault(f, "got: " + ", ".join(dict.fromkeys(got)))
        elif keys and all(keys) and not got:
            self.names.setdefault(f, "opened with: " + ", ".join(dict.fromkeys(keys)))
        elif skill and not got:
            self.names.setdefault(f, "way cleared with a field skill")

    def used(self):
        return set(self.uses) | set(self.names)

    def free(self, least):
        used, out, start = self.used(), [], None
        for f in range(checks.FLAGS + 1):
            if f < checks.FLAGS and f not in used:
                start = f if start is None else start
            elif start is not None:
                if f - start >= least:
                    out.append((start, f - 1))
                start = None
        return out


def load():
    import script_comments
    return script_comments.Names().flags()


def place(fl, script):
    return "%04d %s" % (script, fl.texts.place(script) or "")


def show(fl, f):
    print("flag %d (0x%X): %s" % (f, f, fl.name(f) or ("no name" if f in fl.uses else "not used")))
    for u in fl.uses.get(f, []):
        if u.kind == "script":
            print("  %-5s data/scripts/%04d.s:%d  %s%s" % (u.verb, u.where, u.line, fl.texts.place(u.where) or "",
                                                           '  "%s"' % u.hint if u.hint else ""))
        elif u.kind == "encounter":
            print("  test  data/encounters.txt:%d  %s, when %s" % (u.line, u.where, u.hint))
        else:
            print("  %-5s %s %s" % (u.verb, u.where, u.hint))


def cell(text, width=80):
    text = text.replace("|", "\\|").replace("<", "&lt;")
    return text if len(text) <= width else text[:width - 3].rstrip() + "..."


def few(items, most=3):
    items = list(dict.fromkeys(items))
    return ", ".join(items[:most]) + (" and %d more" % (len(items) - most) if len(items) > most else "")


def doc(fl, out):
    L = ["# List of event flags", "",
         "Written by `make flags` from the files in `data/`, `extracted/` and `symbols/flags.txt`. Do not edit it by hand. What the",
         "numbers mean and which flags are free is in [flags](flags.md). `python3 tools/flags.py 1210` shows every use of a flag.", "",
         "Numbers in the last three columns are scripts (`data/scripts/`). For a flag without a name, the text in quotes is the first",
         "line said after it is set. The test menus of the developers (scripts 0002 to 0005) are left out.", ""]
    last = None
    for f in sorted(fl.used()):
        if f // 100 != last:
            last = f // 100
            L += ["", "## %d to %d" % (last * 100, last * 100 + 99), "",
                  "| Flag | Name | Set | Cleared | Tested |", "|---|---|---|---|---|"]
        uses = [u for u in fl.uses.get(f, []) if u.kind != "script" or u.where not in TEST_SCRIPTS]
        by = {v: ["%04d" % u.where for u in uses if u.kind == "script" and u.verb == v] for v in ("set", "clear", "test")}
        by["test"] += [u.where for u in uses if u.kind == "encounter" or (u.kind == "quest" and u.verb == "test")]
        name = cell(fl.name(f) or "")
        if not name:
            first = next((u for u in uses if u.verb == "set" and u.kind == "script"), None)
            where = fl.texts.place(first.where) if first else None
            name = "; ".join(x for x in (where, first and first.hint and '"%s"' % cell(first.hint, 70).replace('"', "'")) if x)
            if not first and any(u.verb == "set" for u in fl.uses.get(f, [])):
                name = "set only by the test menus"
        L.append("| %d | %s | %s | %s | %s |" % (f, name, few(by["set"]), few(by["clear"]), few(by["test"])))
    with open(out, "w", encoding="utf-8") as fh:
        fh.write("\n".join(L).replace("\n\n\n", "\n\n") + "\n")
    print("wrote %s (%d flags)" % (out, len(fl.used())))


def main(argv):
    if len(argv) < 2 or argv[1] in ("-h", "--help"):
        sys.exit(__doc__)
    if argv[1] == "doc":
        doc(load(), argv[2] if len(argv) > 2 else LIST)
    elif argv[1] == "free":
        try:
            least = checks.number(argv[2], "count", 1, checks.FLAGS) if len(argv) > 2 else 20
        except ValueError as e:
            sys.exit(str(e))
        for lo, hi in load().free(least):
            print("%4d to %4d  %4d flags" % (lo, hi, hi - lo + 1))
    elif argv[1] == "find" and len(argv) > 2:
        fl, word = load(), " ".join(argv[2:]).lower()
        for f in sorted(fl.names):
            if word in fl.names[f].lower():
                print("%4d  %s" % (f, fl.names[f]))
    else:
        try:
            wanted = [checks.number(a, "flag", 0, checks.FLAGS - 1) for a in argv[1:]]
        except ValueError as e:
            sys.exit(str(e))
        fl = load()
        for f in wanted:
            show(fl, f)


if __name__ == "__main__":
    main(sys.argv)
