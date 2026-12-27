#!/usr/bin/env python3
"""Convert data/enemies.txt, items.txt, item_effects.txt, skills.txt and species.txt from the old layout (one row of numbers per
record) to named fields, keeping your edits and comments.  Also turns the position lists at the end of data/scripts/*.s
from raw words into .point and .area lines.

  convert_tables.py [file.txt ...]     (or `make convert`; default: those files and the scripts in data/)

Files that already use named fields are left alone.  The old file is kept in build/table_backup/.
"""
import os
import shutil
import struct
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import records  # noqa: E402
from enemy_data import TABLE as ENEMIES  # noqa: E402
from item_data import TABLE as ITEMS  # noqa: E402
from item_effect_data import TABLE as ITEM_EFFECTS  # noqa: E402
from skill_data import TABLE as SKILLS  # noqa: E402
from species_data import TABLE as SPECIES  # noqa: E402

TABLES = {t.stem: t for t in (ENEMIES, ITEMS, ITEM_EFFECTS, SKILLS, SPECIES)}
OLD_HEADER = ("# Enemy records (ARM9", "# Item records (ARM9", "# Skill records (ARM9", "# Species stat records (ARM9",
              "# Item effect records, per category.",
              "# Edit, then `make build`.", "# words: 0 w0(?)", "#        7 flags (bits 11-15", "# Words 3-7 decimal")


def _plain(s):
    """For comparing names: older exports wrote some symbols differently."""
    return "".join(c if c.isascii() else "?" for c in " ".join(s.split()))


def convert(file, path, names):
    """The new text, or None when the file has no old-layout rows."""
    with open(path, encoding="utf-8-sig") as f:
        lines = f.read().split("\n")
    rows = [ln.split("#")[0].split() for ln in lines]
    if not any(r and records._int(r[0]) is not None for r in rows):
        return None
    out, seen, notes = file.header(), set(), []
    for n, (line, row) in enumerate(zip(lines, rows), 1):
        if not row:
            if line.strip() and not line.startswith(OLD_HEADER):
                notes.append(line.strip())
            continue
        try:
            nums, table = [int(x, 0) for x in row], file.layouts[0]
            if len(file.layouts) > 1:              # rows of item_effects.txt start with the category
                if not 0 <= nums[0] < len(file.layouts):
                    raise ValueError
                table = file.layouts[nums.pop(0)]
            rec, words = nums[0], nums[1:]
            if not 0 <= rec < table.count or (table.word, rec) in seen or len(words) != table.size // 2:
                raise ValueError
            values = table.unpack(struct.pack("<%dH" % len(words), *words))
        except (ValueError, IndexError, struct.error):
            sys.exit("%s:%d: bad line, nothing was converted: %s" % (path, n, line.strip()))
        seen.add((table.word, rec))
        titles = [table.title(names, rec, v) for v in (values, table.original(names, rec))]
        note = line.partition("#")[2].strip()
        if note and _plain(note) not in map(_plain, titles):
            notes.append("# " + note)
        out += [""] + notes + table.render(rec, values, names)
        notes = []
    return "\n".join(out + ([""] + notes if notes else [])) + "\n"


def main(argv):
    if argv[1:2] in (["-h"], ["--help"]):
        sys.exit(__doc__)
    paths = argv[1:] or [t.path for t in TABLES.values() if os.path.exists(t.path)]
    names, new = records.Names.from_extracted(), {}
    for p in paths:
        stem = os.path.splitext(os.path.basename(p))[0]
        if stem not in TABLES:
            sys.exit("%s: expected a file called %s" % (p, ", ".join(s + ".txt" for s in TABLES)))
        new[p] = convert(TABLES[stem], p, names)
    if not argv[1:]:
        import script_asm
        done = 0
        for f in sorted(os.listdir(script_asm.DEFAULT_DIR)) if os.path.isdir(script_asm.DEFAULT_DIR) else []:
            if f.endswith(".s"):
                try:
                    done += script_asm.convert(os.path.join(script_asm.DEFAULT_DIR, f))
                except ValueError as e:
                    sys.exit(str(e))
        print("data/scripts: position lists of %d script(s) converted" % done)
    backup = os.path.join(ROOT, "build", "table_backup", time.strftime("%Y%m%d-%H%M%S"))
    for p, text in new.items():
        if text is None:
            print("%s: already uses named fields" % os.path.relpath(p))
            continue
        os.makedirs(backup, exist_ok=True)
        shutil.copy2(p, backup)
        with open(p, "w", encoding="utf-8") as f:
            f.write(text)
        print("%s: converted (old file in %s)" % (os.path.relpath(p), os.path.relpath(backup, ROOT)))


if __name__ == "__main__":
    main(sys.argv)
