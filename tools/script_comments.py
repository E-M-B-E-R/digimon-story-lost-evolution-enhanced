#!/usr/bin/env python3
"""Keep data/scripts/*.s readable: command names, and `;= "..."` comments with dialogue, item, Digimon, enemy, place, flag and
sound names.

  script_comments.py [scripts_dir]     (or `make comments`, after editing text/ or data/)

Only the name in front of a command number and the `;= "..."` part belong to this tool: `op57` or an older name becomes
the name of tools/script_ops.py.  Operands and your own `; comments` stay as they are.  The
assembler ignores every comment, so the ROM never changes.  Text comes from text/ and names from data/, so the
comments show your version of the game.  Flag names come from tools/flags.py, sound names from tools/sound.py.  Line breaks are shown as spaces, so a whole sentence can be searched.
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import enemy_data  # noqa: E402
import flags  # noqa: E402
import item_data  # noqa: E402
import map_data  # noqa: E402
import records  # noqa: E402
import script_ops  # noqa: E402
import sound  # noqa: E402
import text_data  # noqa: E402

AUTO = re.compile(r'\s*;= "[^"]*"(?: \| "[^"]*")*')
COMMAND = re.compile(r"^(\s+)((?:[A-Za-z]\w*_|op)(\d+))(?![\w:])( *)")
INSN = re.compile(r"^\s+(?:\w*_|op)(\d+)\s+(.*)$")


class Names:
    def __init__(self, ex=None):
        self.text = {}
        for pack in (0, 1, 3, 5):
            path = os.path.join(text_data.DEFAULT_DIR, text_data.file_name(pack) + ".tsv")
            self.text[pack] = {k: v[0] for k, v in text_data.parse(path, pack).items()} if os.path.exists(path) else {}
        rec = records.Names.from_extracted(ex)
        self.items = {i: v["name_msg"] for i, v in item_data.TABLE.load(rec)["item"].items()}
        self.enemies = {i: v["species"] for i, v in enemy_data.TABLE.load(rec)["enemy"].items()}
        self.digimon = rec.msgs["species"]
        self.places = map_data.Places.from_extracted(ex or os.path.join(ROOT, "extracted"))
        self.ex, self.flag_names = ex, None
        self.sounds = sound.parse_names()

    def flags(self, scripts=None):
        """Look through the scripts and data for flags, so that describe() can name them."""
        self.flag_names = flags.Flags(self, scripts, self.ex)
        return self.flag_names

    def message(self, pack, mid):
        return self.text[pack].get(text_data.parse_id(pack, str(mid))) if mid is not None and mid >= 0 else None

    def item(self, i):
        return self.message(0, self.items.get(i))

    def species(self, i):
        return self.message(0, self.digimon.get(i))

    def enemy(self, i):
        return "-" if i == -1 else self.species(self.enemies.get(i))

    def place(self, script):
        """Name of the place a script shows, with its map id."""
        m = self.places.scripts.get(script)
        n = self.places.records.get(m, (0, -1))[1]
        name = self.text[1].get((3, n)) if n >= 0 else None
        return None if m is None else "%s, map %d" % (name, m) if name else "map %d" % m

    def describe(self, op, a):
        """Texts for one instruction; None entries are unknown.  `a` holds ints, or None for variables and labels."""
        if op == 93 and len(a) == 3:                    # say: actor, portrait, message
            return [self.message(3, a[2])]
        if op == 110 and len(a) >= 7:                   # choice: 3 settings, then 4 or 6 messages
            return [self.message(3, m) for m in a[3:]]
        if op == 159 and len(a) == 4:                   # say by a Digimon; mode 1 has one version per personality
            return [self.message(5 if a[0] == 1 else 3, a[2])]
        if op == 121 and a:
            return [self.item(a[0])]
        if op == 141 and len(a) == 3:                   # goto if fewer than a[2] of item a[1]
            return [self.item(a[1])]
        if op in (142, 143) and a:
            return [self.species(a[0])]
        if op == 70 and len(a) == 3:                    # warp: script, point
            return [self.place(a[0])]
        if op == 101:
            return [self.enemy(e) for e in a]
        if op in (41, 43, 44, 103):
            return sound.describe(op, a, self.sounds)
        if self.flag_names:
            return [self.flag_names.name(f) for f in flags.script_flags(op, a)]
        return []


def _int(tok):
    try:
        return int(tok, 0)
    except ValueError:
        return None


def rename(line):
    """Give the command of a line its current name; the operands stay in their column where they fit."""
    m = COMMAND.match(line)
    if not m or int(m.group(3)) not in script_ops.OPS or m.group(2) == script_ops.mnemonic(int(m.group(3))):
        return line
    new, rest = script_ops.mnemonic(int(m.group(3))), line[m.end():]
    return m.group(1) + ("%-22s %s" % (new, rest) if rest else new)


def annotate_line(line, names):
    line = rename(AUTO.sub("", line))
    code, semi, note = line.partition(";")
    m = INSN.match(code)
    if not m:
        return line
    got = names.describe(int(m.group(1)), [_int(t.strip()) for t in m.group(2).split(",")])
    if not any(got):
        return line
    shown = ['"%s"' % " ".join((s if s is not None else "?").replace('"', "'").split()) for s in got]
    return "%s    ;= %s%s" % (code.rstrip(), " | ".join(shown), "  ;" + note if semi else "")


def annotate(text, names):
    return "\n".join(annotate_line(ln, names) for ln in text.split("\n"))


def main(argv):
    if len(argv) > 2 or argv[1:2] in (["-h"], ["--help"]):
        sys.exit(__doc__)
    src = argv[1] if len(argv) > 1 else os.path.join(ROOT, "data", "scripts")
    names, changed = Names(), 0
    names.flags(src)
    for f in sorted(os.listdir(src)):
        if not f.endswith(".s"):
            continue
        path = os.path.join(src, f)
        with open(path, encoding="utf-8", newline="") as fh:
            old = fh.read()
        eol = "\r\n" if "\r\n" in old else "\n"
        new = annotate(old.replace("\r\n", "\n"), names).replace("\n", eol)
        if new != old:
            with open(path, "w", encoding="utf-8", newline="") as fh:
                fh.write(new)
            changed += 1
    print("updated the names and comments of %d script(s)" % changed)


if __name__ == "__main__":
    main(sys.argv)
