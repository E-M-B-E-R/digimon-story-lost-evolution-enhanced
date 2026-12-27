#!/usr/bin/env python3
"""Editable assembly source for the event scripts (SCRIPT_DATA_ROM.PAK) and its assembler.

  script_asm.py export [extracted_dir] [out_dir]   -> data/scripts/NNNN.s (one file per script)
  script_asm.py verify [extracted_dir]             re-assemble every script and compare with the original
  script_asm.py apply  <rom.nds> <out.nds> [dir]

Source format (see docs/script_vm.md for the opcodes):
  Lxxxx:                         a label (named after the original offset; the name is arbitrary)
      name_NN  arg, arg, ...     instruction; NN is the opcode number and is what the assembler uses
      opNN     arg, ...          same, for opcodes that have no name yet
  .word 0x1, 2, -3, ...          raw 32-bit words (file header, data tables, unreached code)
  .byte 0x1, 2                   raw bytes
  .points / .areas               start the two position lists at the end (after .data):
      .point id, x, y                                  a spot on the map, in pixels
      .area  id, x1, y1, x2, y2, x3, y3, x4, y4        four corners, clockwise
Operands are decimal or 0x hex numbers, `v0`..`v7` (script variables) or a label (jump targets).
Text after `;` is a comment.  `;= "..."` comments show dialogue and names; tools/script_comments.py writes them.

Editing rules:
  * Operands and same-size instruction swaps can be done anywhere.
  * A label named after an original offset (L0044) must stay at that offset: the engine starts some
    blocks by address without any reference from the script, so original code cannot move.
  * To add code, put it after the last original instruction and before the `.data` line, under a label
    of your own (e.g. `my_hook:`), and jump to it from an existing instruction.  The assembler moves the
    data tables after it and updates the two header words that locate them.
  * Points and areas can be changed, added and removed; docs/maps.md says what uses them.
"""
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import checks  # noqa: E402
import script_dis  # noqa: E402
import text_data  # noqa: E402
from script_ops import MSG_ARGS, OPS, extra_args, mnemonic  # noqa: E402

DEFAULT_DIR = os.path.join(ROOT, "data", "scripts")
PAK_NAME = "SCRIPT_DATA_ROM.PAK"
VAR_LIMIT = -0x7FFFFFF8
MASK = 0xFFFFFFFF
WORDS_PER_LINE = 8
POINT_ARGS = {53: 0, 54: 1, 77: 2, 167: 1}      # op -> operand that is the id of a point
AREA_ARGS = {52: 0}
# op -> (operand, what it is, lowest, highest); negative operands are variables or "none"
VALUE_ARGS = {
    50: [(1, "map picture row", 0, checks.MAP_ROWS - 1)],
    101: [(i, "enemy", 0, checks.ENEMIES - 1) for i in range(5)],
    121: [(0, "item", 0, checks.ITEMS - 1)],
    141: [(1, "item", 0, checks.ITEMS - 1)],
    142: [(0, "species", 0, checks.SPECIES - 1)],
    143: [(0, "species", 0, checks.SPECIES - 1), (1, "level", 1, checks.MAX_LEVEL)],
}


def _num(v):
    if v < VAR_LIMIT:
        return "v%d" % (v + 0x80000000)
    if v < 0:
        return str(v)
    return "0x%X" % v if v > 9 else str(v)


def position_lists(raw):
    """(points, areas) of a script file, or None when its end holds something else.  points is None without a list."""
    start, mid = struct.unpack_from("<2I", raw, 8)

    def rows(o, end, n):
        out = []
        while o + 2 <= end:
            if struct.unpack_from("<h", raw, o)[0] == -1:
                return out if o + 2 == end else None
            if o + 2 * n > end:
                break
            out.append(struct.unpack_from("<%dh" % n, raw, o))
            o += 2 * n
        return None

    points = rows(start, mid, 3) if start < mid else []
    areas = rows(mid, len(raw), 9)
    if not start <= mid <= len(raw) or points is None or areas is None:
        return None
    return points if start < mid else None, areas


def show_lists(points, areas):
    out = []
    if points is not None:
        out += [".points  ; id, x, y"] + ["    .point %d, %d, %d" % p for p in points]
    return out + [".areas  ; id, then the x, y of 4 corners, clockwise"] + [
        "    .area %d,  %s" % (a[0], ",  ".join("%d, %d" % a[i:i + 2] for i in range(1, 9, 2))) for a in areas]


def check_area(v):
    """The game's test needs corners that go clockwise around a shape without dents."""
    p = [v[i:i + 2] for i in range(1, 9, 2)]
    for k in range(4):
        (ax, ay), (bx, by), (cx, cy) = p[k], p[(k + 1) % 4], p[(k + 2) % 4]
        if (bx - ax) * (cy - by) - (by - ay) * (cx - bx) < 0:
            raise ValueError("the corners of area %d must go clockwise around a shape without dents, or the game never "
                             "finds the player inside" % v[0])


def disassemble(raw):
    s = script_dis.Script(raw)
    labels = {pc for pc in s.labels if pc in s.insns}
    out = ["; script source, see tools/script_asm.py"]
    pc = 0
    lists = position_lists(raw)
    while pc < len(raw):
        if pc == s.code_end:
            out.append(".data")
            if lists:
                return "\n".join(out + show_lists(*lists)) + "\n"
        if pc in s.insns:
            op, args = s.insns[pc]
            if pc in labels:
                out.append("L%04X:" % pc)
            addrs = OPS[op][2]
            a = ", ".join("L%04X" % v if i in addrs and v in labels else _num(v) for i, v in enumerate(args))
            out.append("    %-22s %s" % (mnemonic(op), a) if a else "    %s" % mnemonic(op))
            pc += 4 + 4 * len(args)
        else:
            end = pc
            while end < len(raw) and end not in s.insns and not (pc < s.code_end < end):
                end += 4
            if pc < s.code_end < end:
                end = s.code_end
            end = min(end, len(raw))
            if pc == 0:
                out.append("; header")
            elif pc >= s.code_end:
                out.append("; data tables")
            else:
                out.append("; code not reached from any entry point")
            wend = end - (end - pc) % 4
            for k in range(pc, wend, 4 * WORDS_PER_LINE):
                ws = struct.unpack_from("<%dI" % (min(wend, k + 4 * WORDS_PER_LINE) - k >> 2), raw, k)
                out.append("    .word " + ", ".join("0x%X" % w for w in ws))
            if wend < end:
                out.append("    .byte " + ", ".join("0x%X" % b for b in raw[wend:end]))
            pc = end
    if s.code_end >= len(raw):
        out.append(".data")
    return "\n".join(out) + "\n"


MNEM = re.compile(r"^(?:[a-z_0-9]*?_(\d+)|op(\d+))$")


def assemble(text, name="<script>"):
    items = []  # ("label", name) | ("word", [tokens]) | ("insn", op, [tokens], lineno)
    for n, line in enumerate(text.splitlines(), 1):
        line = line.split(";")[0].strip()
        if not line:
            continue
        if line.endswith(":"):
            items.append(("label", line[:-1].strip(), n))
            continue
        head, _, rest = line.partition(" ")
        if head == ".map":                  # the map id of a new script, see apply()
            continue
        toks = [t.strip() for t in rest.split(",") if t.strip()]
        if head == ".data":
            items.append(("data", n))
            continue
        if head in (".points", ".areas"):
            if any(i[0] == head[1:] for i in items) or (head == ".points" and any(i[0] == "areas" for i in items)):
                raise ValueError("%s:%d: one .points list, then one .areas list" % (name, n))
            if not any(i[0] == "data" for i in items):
                raise ValueError("%s:%d: %s must come after .data" % (name, n, head))
            items.append((head[1:], n))
            continue
        if head in (".point", ".area"):
            part = next((i[0] for i in reversed(items) if i[0] in ("points", "areas")), "")
            if part != head[1:] + "s":
                raise ValueError("%s:%d: %s lines belong below .%ss" % (name, n, head, head[1:]))
            want = 3 if head == ".point" else 9
            try:
                v = [int(t, 0) for t in toks]
            except ValueError:
                raise ValueError("%s:%d: %s takes plain numbers" % (name, n, head))
            if len(v) != want or not all(-32768 <= x <= 32767 for x in v) or v[0] < 0:
                raise ValueError("%s:%d: %s takes %d numbers up to 32767, starting with an id of 0 or more" % (
                    name, n, head, want))
            if want == 9:
                try:
                    check_area(v)
                except ValueError as e:
                    raise ValueError("%s:%d: %s" % (name, n, e))
            items.append(("row", v, n))
            continue
        if head in (".word", ".byte"):
            items.append((head[1:], toks, n))
            continue
        m = MNEM.match(head)
        if not m:
            raise ValueError("%s:%d: bad mnemonic %r" % (name, n, head))
        op = int(m.group(1) or m.group(2))
        if op not in OPS:
            raise ValueError("%s:%d: unknown opcode %d" % (name, n, op))
        items.append(("insn", op, toks, n))

    lists = [i for i in items if i[0] in ("points", "areas", "row")]
    if lists:
        if not any(i[0] == "areas" for i in lists):
            raise ValueError("%s: .points needs an .areas line after it, even without areas" % name)
        first = items.index(lists[0])
        if any(i[0] not in ("points", "areas", "row") for i in items[first:]):
            raise ValueError("%s: nothing can follow the .points and .areas lists" % name)
        if items[first - 1][0] != "data":
            raise ValueError("%s: .points and .areas must come right after .data" % name)
        del items[first:]

    # pass 1: addresses
    labels, pc, data_pos = {}, 0, None
    sizes = []
    for it in items:
        if it[0] == "label":
            if it[1] in labels:
                raise ValueError("%s:%d: duplicate label %s" % (name, it[2], it[1]))
            labels[it[1]] = pc
            sizes.append(0)
        elif it[0] == "word":
            sizes.append(4 * len(it[1]))
        elif it[0] == "byte":
            sizes.append(len(it[1]))
        elif it[0] == "data":
            if data_pos is not None:
                raise ValueError("%s:%d: duplicate .data" % (name, it[1]))
            data_pos = pc
            sizes.append(0)
        else:
            sizes.append(4 + 4 * len(it[2]))
        pc += sizes[-1]

    for lab, at in labels.items():
        m = re.fullmatch(r"L([0-9A-F]{4})", lab)
        if m and int(m.group(1), 16) != at and (data_pos is None or at <= data_pos):
            raise ValueError("%s: label %s moved to 0x%X; labels named after an original offset must stay "
                             "there (put new code after the last original instruction, before .data)"
                             % (name, lab, at))

    def value(tok, n, label_ok):
        if re.fullmatch(r"v[0-7]", tok):
            return (0x80000000 + int(tok[1:])) & MASK
        if label_ok and tok in labels:
            return labels[tok]
        try:
            return int(tok, 0) & MASK
        except ValueError:
            raise ValueError("%s:%d: bad operand %r" % (name, n, tok))

    # pass 2: encode
    out = bytearray()
    for it in items:
        if it[0] in ("label", "data"):
            continue
        if it[0] == "byte":
            out += bytes(value(t, it[2], False) & 0xFF for t in it[1])
            continue
        if it[0] == "word":
            for t in it[1]:
                out += struct.pack("<I", value(t, it[2], False))
            continue
        _, op, toks, n = it
        nm, fixed, addrs = OPS[op]
        if len(toks) < fixed:
            raise ValueError("%s:%d: %s needs %d operands" % (name, n, mnemonic(op), fixed))
        ws = [value(t, n, i in addrs) for i, t in enumerate(toks)]
        signed = [w - (1 << 32) if w >> 31 else w for w in ws[:fixed]]
        if len(toks) != fixed + extra_args(op, signed):
            raise ValueError("%s:%d: %s takes %d operands, got %d"
                             % (name, n, mnemonic(op), fixed + extra_args(op, signed), len(toks)))
        out += struct.pack("<I", op)
        for w in ws:
            out += struct.pack("<I", w)
    if data_pos is not None and len(out) >= 16:
        code_end, size = struct.unpack_from("<2I", out, 8)
        delta = data_pos - code_end
        if delta:
            # the data tables are found through these two header words, so they follow the new code
            struct.pack_into("<2I", out, 8, code_end + delta, size + delta)
    if lists:
        for it in lists:
            if it[0] == "row":
                out += struct.pack("<%dh" % len(it[1]), *it[1])
            elif it[0] == "areas":
                if lists[0][0] == "points":
                    out += b"\xff\xff"
                struct.pack_into("<2I", out, 8, data_pos, len(out))
        out += b"\xff\xff"
    return bytes(out)


def _entries(ex):
    d = os.path.join(ex, "pak", "SCRIPT_DATA_ROM")
    for f in sorted(os.listdir(d)):
        raw = open(os.path.join(d, f), "rb").read()
        if raw[:4] == b"daeh":
            yield int(f[:4]), raw


def export(ex, out):
    import script_comments
    os.makedirs(out, exist_ok=True)
    names, scripts = script_comments.Names(ex), dict(_entries(ex))
    texts = {idx: disassemble(raw) for idx, raw in scripts.items()}
    names.flags(texts)
    for idx, raw in scripts.items():
        text = script_comments.annotate(texts[idx], names)
        if assemble(text) != raw:
            sys.exit("script %d does not round-trip" % idx)
        open(os.path.join(out, "%04d.s" % idx), "w", encoding="utf-8").write(text)
    print("wrote %d scripts to %s" % (len(scripts), out))


def convert(path):
    """Rewrite the `.word` lists at the end of a script source as .points and .areas; everything above stays."""
    with open(path, encoding="utf-8", newline="") as fh:
        old = fh.read()
    lines = old.splitlines()
    at = next((i for i, ln in enumerate(lines) if ln.split(";")[0].strip() == ".data"), None)
    if at is None or any(ln.split(";")[0].strip() in (".points", ".areas") for ln in lines[at:]):
        return False
    raw = assemble(old, os.path.basename(path))
    lists = position_lists(raw)
    if not lists:
        return False
    notes = ["; " + ln.partition(";")[2].strip() for ln in lines[at + 1:] if ";" in ln]
    notes = [n for n in notes if n != "; data tables"]
    eol = "\r\n" if "\r\n" in old else "\n"
    new = eol.join(lines[:at + 1] + notes + show_lists(*lists)) + eol
    if assemble(new, os.path.basename(path)) != raw:
        raise ValueError("%s: could not convert the position lists" % path)
    with open(path, "w", encoding="utf-8", newline="") as fh:
        fh.write(new)
    return True


def verify(ex):
    bad = 0
    for idx, raw in _entries(ex):
        try:
            ok = assemble(disassemble(raw), "%04d" % idx) == raw
        except ValueError as e:
            ok = False
            print(e)
        if not ok:
            bad += 1
            print("script %d: round-trip mismatch" % idx)
    print("%d scripts differ" % bad)
    return bad == 0


# Size of the engine's script load buffer (literal 0xFA74 in the loader at 0x0209CBFC); the largest
# original script (9) is 64114 bytes, so it has almost no room to grow.
MAX_SCRIPT_SIZE = 0xFA74
WARPS, WARP_WORDS = 0x0215960C, {0x020B3654: 0, 0x020B3658: 2, 0x020B36B4: 0}   # s16 pairs (map id, script), -1 ends them
MAP_LINE = re.compile(r"^[ \t]*\.map[ \t]+(\S+)[ \t]*(?:;.*)?$", re.M)


def position_problems(raw):
    """What is wrong with the ids of points and areas: repeated ones, and ones the code uses that do not exist."""
    lists = position_lists(raw)
    if not lists:
        return set()
    ids = [[r[0] for r in rows or []] for rows in lists]
    out = {"%s %d is in the list twice; the game uses the first" % (w, i)
           for w, have in zip(("point", "area"), ids) for i in have if have.count(i) > 1}
    for op, a in script_dis.Script(raw).insns.values():
        for users, at, w, have in ((POINT_ARGS, POINT_ARGS.get(op), "point", ids[0]),
                                   (AREA_ARGS, AREA_ARGS.get(op), "area", ids[1])):
            if at is not None and a[at] >= 0 and a[at] not in have:
                out.add("%s uses %s %d, which is not in the list" % (mnemonic(op), w, a[at]))
    return out


def value_problems(raw):
    """Ids of items, species, enemies, maps and messages that do not exist."""
    out = set()
    for op, a in script_dis.Script(raw).insns.values():
        for at, what, lo, hi in VALUE_ARGS.get(op, ()):
            if a[at] >= 0 and not lo <= a[at] <= hi:
                out.add("%s uses %s %d, but they go from %d to %d" % (mnemonic(op), what, a[at], lo, hi))
        pack, at = MSG_ARGS.get(op, (0, ()))
        for i in at:
            if a[i] >= text_data.count(pack):
                out.add("%s shows message 0x%X, which is not in text/%s.tsv" % (
                    mnemonic(op), a[i], text_data.file_name(pack)))
    return out


def warp_problems(pak, get):
    """Warps to a script or point that does not exist; get(i) = the bytes of script i."""
    points, out = {}, set()
    for i in range(len(pak.orig)):
        raw = get(i)
        if raw[:4] != b"daeh":
            continue
        lists = position_lists(raw)
        points[i] = {p[0] for p in lists[0] or []} if lists else None
    for i in points:
        for op, a in script_dis.Script(get(i)).insns.values():
            if op == 70 and a[0] >= 0 and a[1] >= 0:
                if a[0] not in points:
                    out.add((i, "warp_70 goes to script %d, which does not exist" % a[0]))
                elif points[a[0]] is not None and a[1] not in points[a[0]]:
                    out.add((i, "warp_70 goes to point %d of script %04d, which is not in its list" % (a[1], a[0])))
    return out


def original_maps(rom):
    """{map id: script} from the table the game uses for warps."""
    raw, out, o = rom.arm9.data, {}, WARPS - 0x02000000
    while raw[o:o + 2] != b"\xFF\xFF":
        m, s = struct.unpack_from("<2h", raw, o)
        out[m] = s
        o += 4
    return out


def apply(rom, src=DEFAULT_DIR, warnings=None):
    if not os.path.isdir(src):
        return False
    warnings = [] if warnings is None else warnings
    p = rom.pak(PAK_NAME)
    new, copied = {}, set()                     # map id -> new script; problems that the original scripts have
    for f in sorted(os.listdir(src)):
        if not f.endswith(".s"):
            continue
        if not re.match(r"\d{4}\D", f):
            sys.exit("data/scripts/%s: the name must start with the 4-digit number of the script" % f)
        idx = int(f[:4])
        text = open(os.path.join(src, f), encoding="utf-8").read()
        try:
            data = assemble(text, f)
            ids = MAP_LINE.findall(text)
            if idx < p.count and ids:
                raise ValueError("%s: .map is for new scripts, from %04d on" % (f, p.count))
            if idx >= p.count:
                if idx != len(p.orig):
                    raise ValueError("%s: the next free number is %04d" % (f, len(p.orig)))
                if len(ids) != 1:
                    raise ValueError("%s: a new script needs one line `.map <map id>`" % f)
                map_id = checks.number(ids[0], "%s: map id" % f, 0, 0x7FFF)
                if map_id in new or map_id in original_maps(rom):
                    raise ValueError("%s: map id %d belongs to another script" % (f, map_id))
                new[map_id] = p.add()
        except ValueError as e:
            sys.exit(str(e))
        if len(data) > MAX_SCRIPT_SIZE:
            sys.exit("%s: %d bytes exceeds the engine's script buffer (%d bytes)" % (f, len(data), MAX_SCRIPT_SIZE))
        p.entries[idx][:] = data
        if idx >= p.count:
            copied = copied or {t for i in range(p.count) if p.orig[i][:4] == b"daeh" for t in position_problems(p.orig[i])}
            warnings += ["data/scripts/%s: %s" % (f, t) for t in sorted(    # not those of the script it may be a copy of
                (position_problems(data) - copied) | value_problems(data))]
        elif data != p.orig[idx]:
            warnings += ["data/scripts/%s: %s" % (f, t) for t in sorted(
                (position_problems(data) | value_problems(data)) - position_problems(p.orig[idx]) - value_problems(p.orig[idx]))]
    if not p.dirty():
        return False
    if new:
        old = {**original_maps(rom), **new}
        at = rom.add_extra(b"".join(struct.pack("<2h", m, s) for m, s in old.items()) + b"\xFF" * 4)
        for word, plus in WARP_WORDS.items():
            rom.patch_word(word, at + plus)
    warnings += ["data/scripts/%04d.s: %s" % t for t in sorted(
        warp_problems(p, lambda i: bytes(p.entries[i])) - warp_problems(p, lambda i: p.orig[i]))]
    return True


def apply_row(pak, rows, n, words, op, args):
    """apply_operands for a `<script> <offset> <operation> ...` line of a checks.Rows table."""
    idx = checks.number(words[0], "script", 0, len(pak.orig) - 1)
    pc = checks.number(words[1], "offset", 0, len(pak.orig[idx]))
    rows.once(n, (idx, pc), "script %d, offset 0x%X" % (idx, pc))
    return apply_operands(pak, idx, pc, op, args, "%s:%d" % (rows.path, n))


def apply_operands(pak, idx, pc, op, args, where):
    """Put one row of an operand table (gifts, item_gifts, battles) into script `idx`; True if it wrote.

    data/scripts/*.s holds the same operands, so the row is merged three ways against the original ROM: an
    unedited row leaves the script source alone, and a row and a source edited differently stop the build.
    """
    new = struct.pack("<I%di" % len(args), op, *args)
    end = pc + len(new)
    ent, base = pak.entries[idx], pak.orig[idx][pc:end]
    cur = bytes(ent[pc:end])
    if base[:4] != new[:4] or len(base) != len(new):
        raise ValueError("script %d of the original game has no %s at 0x%X. The first three values say which place in the "
                         "scripts this line is about; keep them as they are" % (idx, OPS[op][0] or "op%d" % op, pc))
    if new == base or new == cur:
        return False
    if cur != base:
        def show(b):
            if b[:4] != new[:4] or len(b) != len(new):
                return "a different instruction"
            return " ".join(str(v) for v in struct.unpack("<%di" % len(args), b[4:]))
        sys.exit("%s: conflicts with data/scripts/%04d.s at offset 0x%X: this row says %s, the script says %s "
                 "(original %s). Change one of them back." % (where, idx, pc, show(new), show(cur), show(base)))
    ent[pc:end] = new
    return True


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
               argv[3] if len(argv) > 3 else DEFAULT_DIR)
    elif len(argv) >= 2 and argv[1] == "verify":
        sys.exit(0 if verify(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted")) else 1)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_DIR)
        print("changed:", rom.finish(argv[3]) or "none")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
