#!/usr/bin/env python3
"""Editable game text: every string of MSG/MESPAK00-05.PAK, one file per pack.

  text_data.py export [extracted_dir] [out_dir]    -> text/MESPAK0N.tsv
  text_data.py apply  <rom.nds> <out.nds> [dir]

Line format:  <message id> TAB <text>      (lines starting with '#' are comments)
Ids are the numbers the scripts and data tables use.  Pack 1 is addressed by page, so its ids are
<page>:<index>.  Text is UTF-8 here and Shift-JIS in the ROM.  Escapes: \\n line break, \\t, \\r, \\\\, \\uXXXX any
character (used for spaces at the end of a string, which editors like to strip).  `^0`, `^P`, ... are the game's
own codes, see docs/text_system.md.

A string may be longer or shorter than the original.  New messages can be added with the next free ids: any
number in packs 0 and 1, and until the last page is full in the others.
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import pak as pakmod  # noqa: E402
import tables  # noqa: E402

DEFAULT_DIR = os.path.join(ROOT, "text")
# pack -> (strings per page or None, ids in hex?, contents)
PACKS = {
    0: (None, False, "names: items, places, Digimon, trees (the name ids of data/items.txt, data/skills.txt, ...)"),
    1: (None, False, "menu and system text, one page per screen; ids are <page>:<index>"),
    2: (100, False, "Digimon descriptions"),
    3: (200, True, "dialogue (the message ids of `say` in data/scripts)"),
    4: (50, False, "item, skill and Digivolution descriptions"),
    5: (100, True, "lines spoken by your Digimon: 6 personalities x 151 messages (digimon_say_159 in data/scripts)"),
}
PAGE_MAX = 0xFFFF      # page buffer of the loader MsgLoadPack (sizes at ARM9 0x02121F30)
# The game keeps the number of strings of a pack in its code and shows string 0 of pack 00 ("ERROR") for any id past it.
# pack -> addresses of that number (ARM9): plain words, or the instruction `cmp rN, #number`
COUNTS = {
    0: (0x02106478,),
    2: (0x02106604, 0x02106664),
    3: (0x021064D0, 0x0210652C),
    4: (0x021065EC,),
    5: (0x021066E8, 0x02106740),
}
DIALOGUE_MAX = 0x7FF   # buffer MsgBoxTask expands a message into (0x020A4D18)
SLOT_MAX = 41          # a ^0-^9 name slot is 42 bytes
_ESC = {"n": "\n", "t": "\t", "r": "\r", "\\": "\\"}


def escape(s):
    s = s.replace("\\", "\\\\").replace("\n", "\\n").replace("\t", "\\t").replace("\r", "\\r")
    return re.sub(r"\s\Z", lambda m: "\\u%04X" % ord(m.group()), s)


def unescape(s):
    def one(m):
        if m.group(1):
            return chr(int(m.group(1), 16))
        if m.group(2) not in _ESC:
            raise ValueError("unknown escape %s" % m.group())
        return _ESC[m.group(2)]
    return re.sub(r"\\(?:u([0-9A-Fa-f]{4})|(.?))", one, s)


def show_id(pack, page, idx):
    per, hexa, _ = PACKS[pack]
    if pack == 1:
        return "%d:%d" % (page, idx)
    n = page * (per or 0) + idx
    return "0x%X" % n if hexa and n > 9 else str(n)


def parse_id(pack, tok):
    if pack == 1:
        page, idx = tok.split(":")
        return int(page), int(idx, 0)
    n, per = int(tok, 0), PACKS[pack][0]
    if n < 0:
        raise ValueError
    return divmod(n, per) if per else (0, n)


def file_name(pack):
    return "MESPAK%02d" % pack


def export(ex, out):
    os.makedirs(out, exist_ok=True)
    for pack, (_, _, what) in PACKS.items():
        raw = open(os.path.join(ex, "data", "MSG", file_name(pack) + ".PAK"), "rb").read()
        L = ["# %s: %s" % (file_name(pack), what),
             "# <message id> TAB <text>.  Edit, then `make build`.  See tools/text_data.py and docs/text_system.md."]
        for page, e in enumerate(pakmod.entries(raw)):
            data = pakmod.read_entry(raw, e)
            strs = tables.decode_msg_page(data)
            if tables.encode_msg_page(strs) != data or any(unescape(escape(s)) != s for s in strs):
                sys.exit("%s page %d does not round-trip" % (file_name(pack), page))
            L += ["%s\t%s" % (show_id(pack, page, i), escape(s)) for i, s in enumerate(strs)]
        path = os.path.join(out, file_name(pack) + ".tsv")
        open(path, "w", encoding="utf-8", newline="\n").write("\n".join(L) + "\n")
        print("wrote %s (%d strings)" % (path, len(L) - 2))


def parse(path, pack):
    """-> {(page, index): (text, line number)}"""
    out, lines = {}, open(path, encoding="utf-8-sig")
    path = os.path.relpath(path)
    for n, line in enumerate(lines, 1):
        line = line.rstrip("\r\n")
        if not line.strip() or line.startswith("#"):
            continue
        tok, _, text = line.partition("\t")
        try:
            key = parse_id(pack, tok.strip())
        except ValueError:
            sys.exit("%s:%d: bad message id %r (expected <id> TAB <text>)" % (path, n, tok[:20]))
        if key in out:
            sys.exit("%s:%d: message %s is already on line %d" % (path, n, tok.strip(), out[key][1]))
        try:
            text = unescape(text)
            if "\0" in text:
                raise ValueError("a string cannot contain a zero byte")
            tables.encode_text(text)
        except UnicodeEncodeError as e:
            sys.exit("%s:%d: the game's Shift-JIS text cannot hold %r" % (path, n, text[e.start:e.end]))
        except ValueError as e:
            sys.exit("%s:%d: %s" % (path, n, e))
        out[key] = (text, n)
    return out


_counts = {}


def count(pack, src=DEFAULT_DIR):
    """How many messages text/MESPAK0N.tsv has (packs that are numbered from start to end)."""
    if (pack, src) not in _counts:
        path = os.path.join(src, file_name(pack) + ".tsv")
        if not os.path.exists(path):
            return 1 << 32
        _counts[pack, src] = 1 + max((page * (PACKS[pack][0] or 0) + i for page, i in parse(path, pack)), default=-1)
    return _counts[pack, src]


def expanded_size(raw):
    """Worst-case bytes after the engine fills in ^ codes (names are up to 41 bytes)."""
    return len(raw) + (SLOT_MAX - 2) * len(re.findall(rb"\^[0-9PpOoNnIiBbTt]", raw))


def check(pack, text, old, page, longest_line, known, where, warnings):
    """Limits for one edited string.  `old` is the original text (None if new), `page` the page's originals."""
    raw = tables.encode_text(text)
    if pack in (3, 5) and expanded_size(raw) > DIALOGUE_MAX:
        sys.exit("%s: message can reach %d bytes with names filled in; the dialogue buffer holds %d. "
                 "Split it into two messages." % (where, expanded_size(raw), DIALOGUE_MAX))
    was = len(tables.encode_text(old)) if old is not None else 0
    if pack == 0:
        limit, why = SLOT_MAX, "names are copied into %d-byte slots" % (SLOT_MAX + 1)
    elif pack in (3, 5):
        limit, why = DIALOGUE_MAX, ""
    else:
        limit = max([len(tables.encode_text(s)) for s in page] or [0])
        why = "the longest original on this page is %d, and this screen may have a small buffer" % limit
    if len(raw) > max(limit, was):
        warnings.append("%s: %d bytes long; %s. Test it in the game." % (where, len(raw), why))
    wide = max(len(ln) for ln in text.split("\n"))
    if wide > longest_line:
        warnings.append("%s: a line has %d characters (longest original line: %d) and may run off the screen"
                        % (where, wide, longest_line))
    odd = "".join(sorted(set(text) - known))
    if odd:
        warnings.append("%s: %s never appears in the original text, so the fonts may not have it" % (where, odd))


def cmp_imm(n):
    """The 12-bit operand of `cmp rN, #n`, or None if the instruction cannot hold n."""
    for rot in range(16):
        v = (n << 2 * rot | n >> (32 - 2 * rot)) & 0xFFFFFFFF
        if v < 256:
            return rot << 8 | v
    return None


def raise_count(rom, pack, old, new):
    """Tell the game that a pack now has `new` strings instead of `old`."""
    for addr in (a for word in COUNTS.get(pack, ()) for a in rom.places(word)):
        word = rom.code_word(addr)
        if word == old:
            rom.set_code_word(addr, new)
        elif word & 0x0FF0FFFF == 0x03500000 | cmp_imm(old):
            n = new
            while cmp_imm(n) is None:  # not every number fits; the next one that does is close
                n += 1
            rom.set_code_word(addr, word & ~0xFFF | cmp_imm(n))
        # anything else was changed by hand in asm/: leave it


def apply(rom, src=DEFAULT_DIR, warnings=None):
    """Write the edited strings.  A string left at its original keeps whatever the ROM has now, so the
    descriptions data/evolution_requirements.txt regenerates survive unless the text itself was edited."""
    warnings = [] if warnings is None else warnings
    changed, known, todo = False, set(), []
    for pack in PACKS:
        p = rom.pak("MSG/%s.PAK" % file_name(pack))
        orig = [tables.decode_msg_page(b) for b in p.orig]
        known.update(*(s for page in orig for s in page))
        path = os.path.join(src, file_name(pack) + ".tsv")
        if os.path.exists(path):
            todo.append((pack, p, orig, os.path.relpath(path), parse(path, pack)))
    for pack, p, orig, path, new in todo:
        per = PACKS[pack][0]
        longest = max(len(ln) for page in orig for s in page for ln in s.split("\n"))
        counts = [0] * len(orig)
        for (page, idx), (_, n) in new.items():
            if page >= len(orig):
                sys.exit("%s:%d: the pack has only %d pages%s" % (
                    path, n, len(orig), "; its last page is full" if per else ""))
            counts[page] = max(counts[page], idx + 1)
        for page, old in enumerate(orig):
            missing = [i for i in range(max(counts[page], len(old))) if (page, i) not in new]
            if missing:
                sys.exit("%s: message %s is missing (blank a string instead of deleting its line; new messages "
                         "must use the next free id)" % (path, show_id(pack, page, missing[0])))
            cur = tables.decode_msg_page(p.entries[page])
            out = list(cur)
            for i in range(counts[page]):
                text, n = new[page, i]
                was = old[i] if i < len(old) else None
                if text == was:
                    continue
                check(pack, text, was, old, longest, known, "%s:%d" % (path, n), warnings)
                out[i:i + 1] = [text]
            if out == cur:
                continue
            data = tables.encode_msg_page(out)
            if len(data) > PAGE_MAX:
                sys.exit("%s: messages %s to %s take %d bytes together; the game loads at most %d"
                         % (path, show_id(pack, page, 0), show_id(pack, page, len(out) - 1), len(data), PAGE_MAX))
            p.entries[page][:] = data
            changed = True
        total, was = ([(len(c) - 1) * (per or 0) + len(c[-1]) for c in (
            [range(max(k, len(o))) for k, o in zip(counts, orig)], orig)])
        if total > was:
            raise_count(rom, pack, was, total)
    return changed


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
               argv[3] if len(argv) > 3 else DEFAULT_DIR)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom, warnings = Rom(argv[2]), []
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_DIR, warnings)
        print("changed:", rom.finish(argv[3]) or "none")
        for w in warnings:
            print("WARNING: " + w, file=sys.stderr)
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
