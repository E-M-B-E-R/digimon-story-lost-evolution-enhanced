#!/usr/bin/env python3
"""Hooks: add new code to the ROM and redirect existing code to it.

Source files are src/*.s.  Directives (one per line, everything else is ARM/Thumb assembly
for keystone; `;` or `@` start a comment only after a directive line is not needed - use `;`):

  @module arm9 | overlay9_NNNN    which binary the following blocks belong to (default arm9)
  @org  <addr> [arm|thumb]        assemble in place at <addr>, overwriting the existing bytes
  @free <Name> [arm|thumb]        assemble into free space; <Name> becomes a symbol
  @replace <Name> <addr> <size> [arm|thumb]
                                  rewrite a whole function (see tools/extract_func.py)
  @hook <addr>                    run the block that follows before the ARM instruction at <addr>

@replace holds the full source of one function (labels, literal pools included).  It is assembled
back over the original <size> bytes (padded with nops) when it fits.  If not, it moves to free space, and each
address where other code enters the old one gets a jump (relocate.py).  Functions of asm/ whose length changed
are handled the same way.

@hook is the easy way to insert code without relocating anything: the instruction at <addr> is
replaced by a branch to a stub in free space.  The stub saves r0-r3, r12, lr and the flags, runs
your code (written in ARM, free to clobber those registers), restores them, executes the displaced
instruction and branches back to <addr>+4.  Only ARM-mode sites are supported, and the displaced
instruction must not be a branch or use the PC (checked with capstone).  Thumb code: use @org.

Inside any block, symbols (`Name` of @free blocks and every label of the asm/ listings, e.g.
`Display_02000A78`) are replaced by their plain address, so `bl MyFunc` works; to take the address
of a Thumb function for `bx`/function pointers write `.word MyFunc+1`.
Branches between ARM and Thumb need `blx`/`bx` as on real hardware; `bl` reaches +-32MB (ARM) /
+-4MB (Thumb).  Registers r4-r11 must be preserved by new functions (AAPCS).

Free space is listed in src/freespace.txt:  `<module> <addr> <size>`.  Blocks are placed word-aligned, in file
order.  Ranges must currently hold only zero bytes.  A block that fits in no range of its module goes to the extra
code block (rompatch.py): up to 128 KB that the start-up code loads after the last overlay.  It is always in memory,
so code of any module can use it.  The game's heap starts after it, so it costs only as much heap as it is long.
"""
import glob
import os
import re
import sys
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import armasm  # noqa: E402
import build_asm  # noqa: E402
import relocate  # noqa: E402
from rompatch import EXTRA_BASE, EXTRA_MAX  # noqa: E402

IDENT = build_asm.IDENT
UNEDITED = re.compile(r";\s*unedited ([0-9A-F]{8})\s*$")
DIRECTIVE = re.compile(r"^\s*@(module|org|free|hook|replace)\s+(.*?)\s*(?:;.*)?$")


def checksum(b):
    """Of a @replace block: extract_func.py writes it into the file, so an untouched one can be skipped unassembled."""
    head = "%s %X %X %d %d\n" % (b["name"], b["addr"], b["size"], b["thumb"], b["pinned"])
    return "%08X" % zlib.crc32((head + b["text"].strip()).encode())


def stamp(path):
    """Add the checksum to a file that holds one unedited @replace block."""
    (b,), text = parse_sources([path]), open(path).read()
    with open(path, "w") as f:
        f.write(re.sub(r"(?m)^(@replace [^;\n]*?)\s*(;.*)?$", r"\1 ; unedited " + checksum(b), text))


def parse_sources(paths):
    """-> list of blocks {module, kind, name|addr, thumb, text, where}"""
    blocks, module = [], "arm9"
    for path in paths:
        cur = None
        for n, line in enumerate(open(path), 1):
            m = DIRECTIVE.match(line)
            if not m:
                if cur is not None:
                    cur["lines"].append(line.split(";")[0].rstrip())
                elif line.split(";")[0].strip():
                    sys.exit("%s:%d: code before any @org/@free" % (path, n))
                continue
            kind, rest = m.groups()
            parts = rest.split()
            if kind == "module":
                module, cur = parts[0], None
                continue
            thumb = "thumb" in parts[1:]
            cur = dict(module=module, kind=kind, thumb=thumb, lines=[], where="%s:%d" % (path, n))
            if kind == "replace":
                cur.update(name=parts[0], addr=int(parts[1], 0), size=int(parts[2], 0), pinned="pinned" in parts)
                mark = UNEDITED.search(line)
                cur["mark"] = mark and mark.group(1)
                blocks.append(cur)
                continue
            if kind in ("org", "hook"):
                cur["addr"] = int(parts[0], 0)
            else:
                cur["name"] = parts[0]
            blocks.append(cur)
    for b in blocks:
        b["text"] = "\n".join(b["lines"])
    return blocks


def sub(text, syms):
    local = set(re.findall(r"^\s*(\.?[A-Za-z_][\w.]*):", text, re.M))
    return IDENT.sub(lambda t: "0x%x" % syms[t.group(0)] if t.group(0) in syms and t.group(0) not in local
                     else t.group(0), text)


def assemble(b, addr, syms, check=True):
    try:
        return armasm.asm(addr, sub(b["text"], syms), b["thumb"], check)
    except armasm.AsmError as e:
        sys.exit("%s: cannot assemble block: %s" % (b["where"], e))


def load_freespace(path):
    pools = {}
    if os.path.exists(path):
        for line in open(path):
            s = line.split("#")[0].split()
            if s:
                pools.setdefault(s[0], []).append([int(s[1], 0), int(s[2], 0)])
    return pools


def expand_hooks(rom, blocks):
    import capstone
    out = []
    for b in blocks:
        if b["kind"] != "hook":
            out.append(b)
            continue
        bl = (rom.arm9 if b["module"] == "arm9" else rom.overlay(
            next(i for i, o in enumerate(rom.ovl) if o["id"] == int(b["module"].split("_")[1]))))
        orig = bl.read(b["addr"], 4)
        cs = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_ARM)
        cs.detail = True
        ins = list(cs.disasm(orig, b["addr"]))
        if len(ins) != 1:
            sys.exit("%s: 0x%08X is not an ARM instruction" % (b["where"], b["addr"]))
        i = ins[0]
        if (i.group(capstone.CS_GRP_JUMP) or i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_RET)
                or "pc" in i.op_str or "r15" in i.op_str):
            sys.exit("%s: cannot displace '%s %s' (branch or PC use)" % (b["where"], i.mnemonic, i.op_str))
        name = "__hook_%08X" % b["addr"]
        body = ("    push {r0-r3, r12, lr}\n    mrs r0, cpsr\n    push {r0}\n" + b["text"] +
                "\n    pop {r0}\n    msr cpsr_f, r0\n    pop {r0-r3, r12, lr}\n    .word 0x%08x\n    b 0x%x\n"
                % (int.from_bytes(orig, "little"), b["addr"] + 4))
        out.append(dict(module=b["module"], kind="free", name=name, thumb=False, text=body, where=b["where"]))
        out.append(dict(module=b["module"], kind="org", addr=b["addr"], thumb=False, text="    b %s" % name,
                        where=b["where"], displaced=True))
    return out


def place(rom, unit, blob, entries, loads):
    """Put a unit where it was if it fits and nothing enters it in the middle.  Else return its size: it must move."""
    size = unit.settle(unit.start)
    if size <= unit.size and not entries and not loads:
        unit.addr = unit.start
        return None
    if unit.module == "arm9" and unit.start < relocate.EARLY_END:
        sys.exit("%s: %s cannot %s: it runs before the extra code block is loaded"
                 % (unit.where, unit.name, "grow" if size > unit.size else "change its length"))
    # the way in: a jump at the start and at each address inside that other code uses
    end = unit.start
    for a in [unit.start] + sorted(entries):
        n = len(relocate.jump(a, 0, unit.thumb))
        if a < end or a + n > unit.end or any(a - 3 <= x < a + n for x in loads):
            sys.exit("%s: %s cannot move: there is no room for a jump at 0x%08X (%d bytes)" % (unit.where, unit.name, a, n))
        end = a + n
    return unit.settle(0)


def way_in(unit, entries, syms):
    """{address in the old code: address in the new code}"""
    out = {unit.start: unit.addr}
    for a in sorted(entries):
        if unit.listing:
            x = unit.by_addr.get(a)
            named = [i for n, i in unit.labels.items() if n.endswith("%08X" % a)]
            if x is None and not named:
                sys.exit("%s: other code continues at 0x%08X inside %s, and that line was deleted. Keep its line, or its label "
                         "`.loc_%08X:` in front of the code that takes its place" % (unit.where, a, unit.name, a))
            out[a] = named[0].at if named else x.at
        else:
            named = [i for n, i in unit.labels.items() if syms.get(n) == a or n.endswith("%08X" % a)]
            if not named:
                sys.exit("%s: other code continues at 0x%08X inside %s, and the block has no label for it"
                         % (unit.where, a, unit.name))
            out[a] = named[0].at
    return out


def apply(rom, src_dir=None, units=(), asm_dir=None):
    """units: functions of asm/ that changed their length (relocate.Unit)."""
    src_dir = src_dir or os.path.join(ROOT, "src")
    paths = sorted(glob.glob(os.path.join(src_dir, "**", "*.s"), recursive=True))
    if not paths and not units:
        return False
    blocks = parse_sources(paths)
    blocks = expand_hooks(rom, blocks)
    pools = load_freespace(os.path.join(src_dir, "freespace.txt"))
    asm_dir = asm_dir or os.path.join(ROOT, "asm")
    modules = {}

    def blob(name):
        if name not in modules:
            if name == "arm9":
                modules[name] = rom.arm9
            else:
                oid = int(name.split("_")[1])
                modules[name] = rom.overlay(next(i for i, o in enumerate(rom.ovl) if o["id"] == oid))
        return modules[name]

    syms = dict(build_asm.all_labels(asm_dir))

    claimed = []  # (module, start, end, where) of the original code each block takes over

    def claim(b, addr, size, displaced=False):
        """Stop if another block or an asm/ or data/ edit already changed the bytes this block replaces."""
        for mod, s, e, where in claimed:
            if mod == b["module"] and addr < e and s < addr + size:
                sys.exit("%s: overlaps the block at %s (0x%08X)" % (b["where"], where, max(addr, s)))
        claimed.append((b["module"], addr, addr + size, b["where"]))
        bl = blob(b["module"])
        if displaced:  # @hook runs the instruction it found there, edited or not
            return
        o = addr - bl.base
        for i in range(size):
            if bl.data[o + i] != bl.orig[o + i]:
                sys.exit("%s: conflicts with an edit in asm/ or data/ at 0x%08X, which this block would overwrite. "
                         "Keep the change in one place." % (b["where"], (addr + i) & ~3))

    holders = {f["name"]: 0 for f in blocks if f["kind"] in ("free", "replace")}
    placed, units = [], list(units)
    for u in units:
        claim(dict(module=u.module, where=u.where), u.start, u.size, True)
        if u.module == "arm9" and relocate.ITCM[0] <= u.start < relocate.ITCM[1]:
            sys.exit("%s: the length of %s cannot change: it is copied to 0x01FF8000 and runs there" % (u.where, u.name))
    for b in blocks:
        if b["kind"] != "replace":
            placed.append(b)
            continue
        if b["mark"] == checksum(b):
            continue
        o = b["addr"] - blob(b["module"]).base
        if assemble(b, b["addr"], {**holders, **syms}, check=False) == blob(b["module"]).orig[o:o + b["size"]]:
            continue  # unedited extract_func.py output: nothing to replace, and asm/ or data/ edits stay
        unit = relocate.from_text(b)
        claim(b, b["addr"], b["size"])
        units.append(unit)
    blocks = placed

    # pass 1: size and place the free blocks and the functions that move
    first = extra = (len(rom.extra) + 3) & ~3       # new records of data/ come before the code

    def find_room(module, size, where):
        nonlocal extra
        for pool in pools.get(module, []):
            if pool[1] >= size:
                addr, step = pool[0], (size + 3) & ~3
                pool[0] += step
                pool[1] -= step
                return addr
        addr = EXTRA_BASE + extra
        extra += (size + 3) & ~3
        if extra > EXTRA_MAX:
            sys.exit("%s: no room for %d bytes: the extra code block holds %d bytes and %d are in use"
                     % (where, size, EXTRA_MAX, extra - ((size + 3) & ~3)))
        return addr

    for b in (b for b in blocks if b["kind"] == "free"):
        size = len(assemble(b, 0, {**{f["name"]: 0 for f in blocks if f["kind"] == "free"}, **syms}))
        b["addr"] = find_room(b["module"], size, b["where"])
        b["extra"] = b["addr"] >= EXTRA_BASE
        syms[b["name"]] = b["addr"]
    refs, ways = relocate.References(asm_dir, lambda d: (*build_asm.parse_module(d), build_asm.module(d).thumb)) if units else None, {}
    listed = dict(syms)
    for u in units:
        u.prepare(blob(u.module), getattr(u, "code_follows", False))
        entries, loads = refs.into(u.module, u.start, u.end, u.thumb)
        entries = {a for a in entries if not u.inside(a)}
        size = place(rom, u, blob(u.module), entries, loads)
        if size is not None:
            u.addr = find_room(u.module, size, u.where)
        u.settle(u.addr)
        ways[u] = way_in(u, entries, listed) if u.addr != u.start else {}
        syms[u.name] = u.addr
        syms.update({n: i.at for n, i in u.labels.items() if n in syms})

    # pass 2: assemble for real and write
    changed = extra > first
    rom.extra += bytes(extra - len(rom.extra)) if changed else b""
    code = [(u, u.emit(syms)) for u in units]           # all of them first: they read numbers from the old code
    for u, data in code:
        bl = blob(u.module)
        if u.addr >= EXTRA_BASE:
            o = u.addr - EXTRA_BASE
            rom.extra[o:o + len(data)] = data
        elif u.addr == u.start:
            nop = armasm.NOP[u.thumb]
            rest = u.size - len(data)
            bl.write(u.addr, data + bytes(rest % len(nop)) + nop * (rest // len(nop)))
        else:
            if any(bl.read(u.addr, len(data))):
                sys.exit("%s: free space at 0x%08X is not zero-filled" % (u.where, u.addr))
            bl.write(u.addr, data)
        taken = set()
        for a, new in ways[u].items():
            j = relocate.jump(a, new, u.thumb)
            bl.write(a, j)
            taken.update(range(a, a + len(j)))
        rom.relocated.append(dict(module=u.module, start=u.start, end=u.end, copies=u.copies(),
                                  gone=(lambda a, t=taken, stays=u.addr == u.start: stays or a in t)))
        print("  %s: %s, 0x%X -> 0x%X bytes%s" % (u.module, u.name, u.size, len(data), "" if u.addr == u.start else
                                                  ", moved to 0x%08X" % u.addr))
        changed = True
    for b in blocks:
        data = assemble(b, b["addr"] & ~1, syms)
        if b.get("extra"):
            o = b["addr"] - EXTRA_BASE
            rom.extra[o:o + len(data)] = data
            continue
        bl = blob(b["module"])
        if b["kind"] == "free" and any(bl.read(b["addr"], len(data))):
            sys.exit("%s: free space at 0x%08X is not zero-filled" % (b["where"], b["addr"]))
        if b["kind"] == "org":
            o = b["addr"] - bl.base
            if bl.orig[o:o + len(data)] == data:
                continue  # same as the original (e.g. an unedited src/funcs file): leave asm/ and data/ edits alone
            claim(b, b["addr"], len(data), b.get("displaced"))
        if bl.read(b["addr"], len(data)) != data:
            changed = True
        bl.write(b["addr"], data)
    return changed


def main(argv):
    from rompatch import Rom
    if len(argv) < 3:
        sys.exit(__doc__)
    rom = Rom(argv[1])
    apply(rom, argv[3] if len(argv) > 3 else None)
    print("changed:", rom.finish(argv[2]) or "none")


if __name__ == "__main__":
    main(sys.argv)
