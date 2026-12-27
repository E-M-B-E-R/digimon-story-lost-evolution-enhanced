#!/usr/bin/env python3
"""Turn one function of the asm/ listings into editable, position-independent source.

Usage: extract_func.py <module> <FunctionName|0xADDR> [out.s]    (default: src/funcs/<Name>.s)

The output is a `@replace` block for tools/hooks.py: plain instructions without byte columns,
local labels kept, literal-pool loads rewritten as `ldr rN, <pool label>`, pool words that point at a
known function written as that function's label.  Built unmodified, it reproduces the original
bytes exactly (`make build` leaves the ROM identical); edit it freely - it may grow or
shrink.  Needs `make asm` (asm/) first.
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)

LINE = re.compile(r"^\s+(\S+)(?:\s+(.*?))?\s*; ([0-9A-F]{8})(?: ([0-9a-f]+))?$")
GLOBAL = re.compile(r"^([A-Za-z_]\w*)::$")
LOCAL = re.compile(r"^(\.[\w.]+):$")
HEAD = re.compile(r"^; (arm|thumb) at 0x([0-9A-F]{8}), 0x([0-9A-F]+) bytes")
PCLDR = re.compile(r"^ldr(\w*)\s+(\w+), \[pc, #(-?)0x([0-9a-f]+)\]$")


_CACHE = {}


def load_module(moddir):
    if moddir in _CACHE:
        return _CACHE[moddir]
    files = _CACHE[moddir] = {}
    for d, _, fs in os.walk(moddir):
        for f in fs:
            if f.endswith(".s"):
                files[os.path.join(d, f)] = open(os.path.join(d, f)).read().split("\n")
    return files


def fragments(files):
    """All function fragments of the module sorted by address: (addr, size, mode, name, path, line)."""
    out = []
    for path, lines in files.items():
        for i, line in enumerate(lines):
            m = GLOBAL.match(line)
            if not m:
                continue
            for j in range(i + 1, min(i + 12, len(lines))):
                h = HEAD.match(lines[j])
                if h:
                    out.append((int(h.group(2), 16), int(h.group(3), 16), h.group(1), m.group(1), path, i))
                    break
    return sorted(out)


BRANCH = re.compile(r"^b(eq|ne|cs|hs|cc|lo|mi|pl|vs|vc|hi|ls|ge|lt|gt|le)?$")


def falls_through(mn, op):
    if mn in ("b", "bx") or (re.match(r"^(pop|ldm\w*)$", mn) and "pc" in op):
        return False
    return not (mn.startswith(("ldr", "mov")) and re.match(r"^pc,", op))


def read_items(lines, start, addr, end, labels, items, mode):
    pending = []
    i = start + 1
    while i < len(lines) and not GLOBAL.match(lines[i]):
        if lines[i].strip() in (".arm", ".thumb"):
            mode = lines[i].strip()[1:]
        m = LOCAL.match(lines[i])
        if m:
            pending.append(m.group(1))
        else:
            m = LINE.match(lines[i])
            if m:
                mn, op, a, rawb = m.groups()
                a = int(a, 16)
                if a >= end:
                    break
                if a >= addr:
                    labels.setdefault(a, []).extend(pending)
                    pending = []
                    items.append((a, mn, op or "", rawb, mode))
            elif lines[i].strip() and lines[i].strip()[0] not in ";.":
                sys.exit("line %d of the listing was added by hand (%s): the function is already being edited in asm/"
                         % (i + 1, lines[i].strip()))
        i += 1


def extract(moddir, key):
    files = load_module(moddir)
    frags = fragments(files)
    want = int(key, 0) if key.lower().startswith("0x") else None
    first = next((k for k, f in enumerate(frags) if f[3] == key or f[0] == want), None)
    if first is None:
        sys.exit("function %r not found" % key)
    addr, size, mode, name = frags[first][:4]
    thumb = mode == "thumb"
    items, labels, names = [], {}, {}
    gl = {f[0]: f[3] for f in frags}
    k, end = first, addr
    while True:
        a0, sz, md, nm, path, ln = frags[k]
        if md != mode or a0 < end:
            sys.exit("%s: function continues into a different mode at 0x%08X" % (name, end))
        if a0 > end:  # literal pool / data between the fragments belongs to the function
            pa, psz, _, _, ppath, pln = frags[k - 1]
            read_items(files[ppath], pln, end, a0, labels, items, mode)
        names[a0] = nm
        read_items(files[path], ln, a0, a0 + sz, labels, items, mode)
        end = a0 + sz
        last = next((it for it in reversed(items) if not it[1].startswith(".") and it[4] == mode), None)
        need = last is not None and falls_through(last[1], last[2])
        for a, mn, op, rawb, md in items:
            if md == mode and BRANCH.match(mn) and mn != "b":
                t = op.strip()
                tgt = int(t[5:], 16) if t.startswith(".loc_") else next((x for x, n in gl.items() if n == t), None)
                if tgt is not None and tgt >= end and tgt - end < 0x400:
                    need = True
        if not need:
            break
        k += 1
        if k >= len(frags):
            sys.exit("%s: ran off the end of the module" % name)
    size = end - addr
    # fragment names inside the region become local labels
    for a, nm in names.items():
        if a != addr:
            labels.setdefault(a, []).insert(0, nm)
    byaddr = {it[0] for it in items}
    known = {m.group(1) for ls in files.values() for m in map(LOCAL.match, ls) if m}
    word_at = {}
    for ls in files.values():
        for line in ls:
            m = LINE.match(line)
            if m and m.group(1) == ".word":
                word_at[int(m.group(3), 16)] = int(m.group(2), 16)
            elif m and m.group(4) and len(m.group(4)) == 8:
                word_at[int(m.group(3), 16)] = int.from_bytes(bytes.fromhex(m.group(4)), "little")

    outside = set()

    def target(a, mn, op):
        m = PCLDR.match("%s %s" % (mn, op))
        if not m:
            return None, None
        off = -int(m.group(4), 16) if m.group(3) else int(m.group(4), 16)
        tgt = ((a + 4) & ~3) + off if thumb else a + 8 + off
        if tgt not in byaddr:
            if tgt not in word_at:
                sys.exit("%s: pc-relative load at 0x%08X reads unknown data 0x%08X" % (name, a, tgt))
            outside.add(tgt)
        return m, tgt

    pools = set()
    for a, mn, op, rawb, md in items:
        if md != mode:
            continue
        m, tgt = target(a, mn, op)
        if m:
            pools.add(tgt)
    out = []
    for a, mn, op, rawb, md in items:
        for lb in labels.get(a, []):
            out.append("%s:" % lb)
        if a in pools:
            out.append("Pool_%08X:" % a)
        if md != mode and mn not in (".word", ".hword", ".byte"):
            # the listing switched instruction set inside the function (usually mis-disassembled data)
            v = int.from_bytes(bytes.fromhex(rawb), "little")
            out.append("\t.%s 0x%0*X" % ("hword" if len(rawb) == 4 else "word", len(rawb), v))
            continue
        if mn in (".word", ".hword", ".byte"):
            if mn == ".word":
                v = int(op, 16)
                if v in gl and v != addr:
                    op = gl[v]
            out.append("\t%s %s" % (mn, op))
            continue
        m, tgt = target(a, mn, op)
        if m:
            out.append("\tldr%s %s, Pool_%08X" % (m.group(1), m.group(2), tgt))
        elif re.search(r"\bpc\b", op) and not re.match(r"^(push|pop|ldm|stm|bx|ldr)", mn) \
                and not (mode == "arm" and re.match(r"^(pc, pc, \w+, lsl #2|lr, pc)$", op)):
            sys.exit("%s: unsupported PC use at 0x%08X: %s %s" % (name, a, mn, op))
        else:
            m = re.match(r"^\.loc_([0-9A-F]{8})$", op)
            if m and op not in known:
                op = "0x%s" % m.group(1)  # branch target the listing never defined: keep it absolute
            out.append("\t%s %s" % (mn, op) if op else "\t%s" % mn)
    priv = len(out)
    if outside:
        # the original literal pool is shared and lies beyond the function: give it a private copy
        out.append("\t.align 2" if thumb else "\t.align 2")
        for tgt in sorted(outside):
            v = word_at[tgt]
            out.append("Pool_%08X:" % tgt)
            out.append("\t.word %s" % (gl[v] if v in gl and v != addr else "0x%08X" % v))
    return name, mode, addr, size, out, priv


def check(moddir, name, addr, size, thumb, body, priv):
    """Refuse output that does not assemble back to the original bytes."""
    import build_asm
    import hooks
    pieces, syms = build_asm.parse_module(moddir)[0], build_asm.all_labels(os.path.dirname(moddir))
    orig = b"".join(pieces[a] for a in sorted(pieces) if addr <= a < addr + size)
    # the private pool copies are not part of the original: test against the original shared pool
    syms = dict(syms)
    for line in body[priv:]:
        m = re.match(r"^Pool_([0-9A-F]{8}):$", line)
        if m:
            syms[line[:-1]] = int(m.group(1), 16)
    blk = dict(text="\n".join(body[:priv]), thumb=thumb, where=name)
    try:
        new = hooks.assemble(blk, addr, syms, check=False)
    except SystemExit as e:
        sys.exit("%s: extraction does not assemble (%s)" % (name, e))
    if new != orig:
        sys.exit("%s: extraction does not reproduce the original bytes (%d vs %d); the listing probably "
                 "contains mis-disassembled data" % (name, len(new), len(orig)))


def main(argv):
    if len(argv) < 3:
        sys.exit(__doc__)
    module, key = argv[1], argv[2]
    name, mode, addr, size, body, priv = extract(os.path.join(ROOT, "asm", module), key)
    check(os.path.join(ROOT, "asm", module), name, addr, size, mode == "thumb", body, priv)
    out = argv[3] if len(argv) > 3 else os.path.join(ROOT, "src", "funcs", "%s.s" % name)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    text = "@module %s\n@replace %s 0x%08X 0x%X %s\n%s\n" % (
        module, name, addr, size, mode, "\n".join(body))
    open(out, "w").write(text)
    import hooks
    hooks.stamp(out)
    print("wrote %s (%d lines)" % (out, len(body)))


if __name__ == "__main__":
    main(sys.argv)
