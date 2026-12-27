"""Functions that no longer have their original shape.

A function of asm/ whose lines were added, removed or reordered, and every edited `@replace` block of src/, becomes a
Unit here.  A unit is laid out again: jumps, literal loads, `add rN, pc` and jump tables are encoded for the new place.
Addresses are calculated here, not by keystone, because keystone writes wrong code without an error if a target is out
of range.

A unit that still fits and that nothing enters in the middle stays where it was.  Any other one goes to free space
(tools/hooks.py picks it).  The old code stays as it is, because other functions may load numbers from it, except for a
jump at each address where other code enters.
"""
import os
import re
import sys

import armasm

DATA = {".word": 4, ".hword": 2, ".byte": 1, ".short": 2, ".long": 4}
CONDS = "eq ne hs lo mi pl vs vc hi ls ge lt gt le al".split()
COND = {**{c: i for i, c in enumerate(CONDS)}, "cs": 2, "cc": 3, "": 14}
BRANCH = re.compile(r"^(b|bl|blx)(%s|cs|cc)?$" % "|".join(CONDS))
IDENT = re.compile(r"\.?[A-Za-z_][\w.]*")
NAME = re.compile(r"^\.?[A-Za-z_][\w.]*$")
LABEL = re.compile(r"^\s*(\.?[A-Za-z_][\w.]*)::?\s*")
PCLOAD = re.compile(r"^(\w+)\s*,\s*\[\s*pc\s*(?:,\s*#(-?)(0x[0-9a-fA-F]+|\d+)\s*)?\]$")
REGS = {"sb": 9, "sl": 10, "fp": 11, "ip": 12, "sp": 13, "lr": 14, "pc": 15, **{"r%d" % i: i for i in range(16)}}
EARLY_END = 0x02000C5C                      # start-up code: runs before the extra code block is loaded
ITCM = 0x0215C100, 0x0215C640               # copied to 0x01FF8000 at boot, so it does not run at its listed address


class RangeError(Exception):
    def __init__(self, item, what):
        self.item, self.what = item, what


def sign(v, bits):
    return v - (1 << bits) if v >> (bits - 1) & 1 else v


# --- one instruction ---------------------------------------------------------------------------------------------------

def reference(raw, a, thumb):
    """(kind, target address) of an instruction that depends on where it is; kind: branch, load, adr.  None if it does not."""
    w = int.from_bytes(raw, "little")
    if thumb:
        if len(raw) == 4:
            if w & 0xF800 != 0xF000 or w >> 27 not in (0x1D, 0x1F):
                return None
            t = a + 4 + sign((w & 0x7FF) << 12 | (w >> 16 & 0x7FF) << 1, 23)
            return "branch", t if w >> 27 == 0x1F else t & ~3
        if w & 0xF000 == 0xD000 and w >> 8 & 15 < 14:
            return "branch", a + 4 + sign(w & 0xFF, 8) * 2
        if w & 0xF800 == 0xE000:
            return "branch", a + 4 + sign(w & 0x7FF, 11) * 2
        if w & 0xF800 in (0x4800, 0xA000):
            return "load" if w & 0xF800 == 0x4800 else "adr", (a + 4 & ~3) + (w & 0xFF) * 4
        return None
    if w >> 25 & 7 == 5:
        return "branch", a + 8 + sign(w & 0xFFFFFF, 24) * 4 + (w >> 23 & 2 if w >> 28 == 15 else 0)
    if w >> 28 == 15:
        return None
    up = 1 if w >> 23 & 1 else -1
    if w & 0x0F3F0000 == 0x051F0000:
        return "load", a + 8 + up * (w & 0xFFF)
    if w & 0x0F6F0090 == 0x014F0090 and w & 0x60 and (w >> 20 & 1 or w & 0x60 == 0x40):
        return "load", a + 8 + up * (w >> 4 & 0xF0 | w & 15)
    if w & 0x0FFF0000 in (0x028F0000, 0x024F0000):
        r = (w >> 8 & 15) * 2
        v = (w & 0xFF) >> r | (w & 0xFF) << (32 - r) & 0xFFFFFFFF
        return "adr", a + 8 + (v if w & 0x00800000 else -v)
    return None


def retarget(raw, a, thumb, t, item):
    """The same instruction at address a with target t."""
    w, n = int.from_bytes(raw, "little"), len(raw)

    def off(base, bits, step, signed=True):
        d = t - base
        lo, hi = (-(1 << bits - 1), (1 << bits - 1) - 1) if signed else (0, (1 << bits) - 1)
        if d % step or not lo <= d // step <= hi:
            raise RangeError(item, d)
        return d // step & (1 << bits) - 1

    if thumb:
        if n == 4:
            x = off(a + 4 & ~3 if w >> 27 == 0x1D else a + 4, 22, 2)
            w = w & 0xF800F800 | x >> 11 | (x & 0x7FF) << 16
        elif w & 0xF000 == 0xD000:
            w = w & 0xFF00 | off(a + 4, 8, 2)
        elif w & 0xF800 == 0xE000:
            w = w & 0xF800 | off(a + 4, 11, 2)
        else:
            w = w & 0xFF00 | off(a + 4 & ~3, 8, 4, False)
    elif w >> 25 & 7 == 5:
        if w >> 28 == 15:
            x = off(a + 8, 25, 2)
            w = w & 0xFE000000 | (x & 1) << 24 | x >> 1
        else:
            w = w & 0xFF000000 | off(a + 8, 24, 4)
    else:
        d = t - a - 8
        up, d = 0x00800000 if d >= 0 else 0, abs(d)
        if w & 0x0F3F0000 == 0x051F0000:
            if d > 0xFFF:
                raise RangeError(item, d)
            w = w & ~0x00800FFF | up | d
        elif w & 0x0E000000:
            for r in range(16):
                v = (d << 2 * r | d >> (32 - 2 * r)) & 0xFFFFFFFF
                if v < 256:
                    w = w & 0xF000F000 | (0x028F0000 if up else 0x024F0000) | r << 8 | v
                    break
            else:
                raise RangeError(item, d)
        else:
            if d > 0xFF:
                raise RangeError(item, d)
            w = w & ~0x00800F0F | up | (d & 0xF0) << 4 | d & 15
    return w.to_bytes(n, "little")


def ends(mn, op):
    """True if the code never continues behind this instruction."""
    return mn in ("b", "bx") or mn in ("pop", "ldm") and "pc" in op or mn in ("ldr", "mov") and re.match(r"pc\s*,", op)


# --- a function -------------------------------------------------------------------------------------------------------

class Item:
    """One line.  addr: its original address, None for a new line; raw: original bytes of an unedited instruction."""
    __slots__ = "addr mn op raw where labels at pool ref entries".split()

    def __init__(self, addr, mn, op, raw, where, labels=()):
        self.addr, self.mn, self.op, self.raw, self.where, self.labels = addr, mn, op, raw, where, list(labels)
        self.at = self.pool = self.ref = self.entries = None

    @property
    def data(self):
        return self.mn.startswith(".")

    def text(self):
        return ("%s %s" % (self.mn, self.op)).strip()


class Unit:
    """name, module, start, size, thumb: the original function; items: its lines now."""

    def __init__(self, name, module, start, size, thumb, items, where, listing=True):
        self.name, self.module, self.start, self.size, self.thumb = name, module, start, size, thumb
        self.items, self.where, self.listing = items, where, listing
        self.end = start + size
        self.addr = None                # where it goes
        self.pools = {}                 # index of the item they follow (last: len(items)-1) -> [(key, value)]
        self.prepared = False

    def fail(self, item, text):
        sys.exit("%s: %s" % (item.where if item else self.where, text))

    # -- reading the lines --
    def prepare(self, blob, code_follows):
        if self.prepared:
            return
        self.prepared = True
        if not any(not i.data for i in self.items):
            self.fail(None, "%s has no code left" % self.name)
        last = self.items[-1]
        if self.listing and code_follows and not last.data and not ends(last.mn, last.op):
            self.items.append(Item(None, "b", "0x%X" % self.end, None, last.where))     # it ran on into the next function
        self.by_addr = {i.addr: i for i in self.items if i.addr is not None}
        self.blob = blob
        self.labels = {}
        for i in self.items:
            for n in i.labels:
                if n in self.labels:
                    self.fail(i, "the label %s is used twice in %s" % (n, self.name))
                self.labels[n] = i
        for i in self.items:
            if i.data:
                continue
            if i.raw:
                if bytes(blob.read(i.addr, len(i.raw))) != i.raw:
                    self.fail(i, "conflicts with an edit in data/ at 0x%08X: the build changes this instruction itself" % i.addr)
                i.ref = reference(i.raw, i.addr, self.thumb)
            else:
                self.read_text(i)
        self.tables()

    def read_text(self, i):
        """Find what an edited or new instruction refers to: ref = (kind, address, label or number)."""
        mn, op = i.mn.lower(), i.op
        m = PCLOAD.match(op)
        if m and mn.startswith("ldr"):
            if i.addr is None:
                self.fail(i, "a new line cannot count from pc: use `%s %s, =value` or a label" % (i.mn, m.group(1)))
            n = int(m.group(3) or "0", 0) * (-1 if m.group(2) else 1)
            i.ref = "load", (i.addr + 4 & ~3 if self.thumb else i.addr + 8) + n
            i.op = m.group(1)
            return
        m = re.match(r"^(\w+)\s*,\s*(=?)\s*([^\[\]#=,]+)$", op)
        if m and mn.startswith("ldr") and (m.group(2) or m.group(3) not in REGS and NAME.match(m.group(3).strip())):
            i.ref = ("value" if m.group(2) else "load"), m.group(3).strip()
            i.op = m.group(1)
        elif m and re.match(r"^adr", mn):
            i.ref, i.op = ("adr", m.group(3).strip()), m.group(1)
        elif BRANCH.match(mn) and op.lower() not in REGS:
            i.ref = "branch", op.lstrip("#").strip()
        elif re.search(r"\bpc\b", op) and i.addr is None and not re.match(r"^(push|pop|ldm|bx|mov|ldr)", mn) \
                and not re.match(r"^pc\s*,\s*pc\s*,\s*\w+\s*,\s*lsl\s+#2$", op):
            self.fail(i, "`%s` counts from pc: use a label" % i.text())

    def tables(self):
        """Jump tables: ARM ones are a row of jumps behind `add pc, pc, rN, lsl #2`, Thumb ones a list of distances."""
        for k, i in enumerate(self.items):
            if re.match(r"^mov\w*$", i.mn) and re.match(r"^lr\s*,\s*pc$", i.op) and i.addr is not None:
                if k + 1 == len(self.items) or self.items[k + 1].addr != i.addr + (2 if self.thumb else 4):
                    self.fail(i, "no line can be added or removed behind `%s`: it sets where the next call returns to" % i.text())
            if i.data or not re.match(r"^pc\s*,", i.op) or i.addr is None or not self.listing:
                continue
            if not self.thumb and re.match(r"^add\w*$", i.mn) and re.match(r"^pc, pc, \w+", i.op):
                row, a = [], i.addr + 4
                while a in self.by_addr and ends(self.by_addr[a].mn, self.by_addr[a].op):
                    row.append(self.by_addr[a])
                    a += 4
                if not i.op.endswith("lsl #2") or len(row) < 2:
                    self.fail(i, "%s cannot change its length: it calculates a jump into its own code here" % self.name)
                pos = self.items.index(row[-1])
                for x in self.items[k + 1:pos + 1]:
                    if not ends(x.mn, x.op):
                        self.fail(x, "only `b` lines can stand in the jump table that starts at 0x%08X" % (i.addr + 4))
                if any(a not in self.by_addr for a in range(i.addr + 4, row[-1].addr, 4)) or pos <= k:
                    self.fail(i, "lines of the jump table behind this one were moved")
            elif self.thumb and i.mn == "add":
                base, a = i.addr + 4, i.addr + 2
                low, j = None, k + 1
                while j < len(self.items) and self.items[j].addr == a and self.items[j].data and (low is None or a < low):
                    x = self.items[j]
                    n = DATA[x.mn]
                    v = self.blob.read(a, n)
                    x.entries = []
                    for o in range(0, n, 2):
                        t = base + sign(int.from_bytes(v[o:o + 2], "little"), 16)
                        ok = self.start <= t < self.end and t >= a + n and (low is None or a + o < low)
                        if ok:
                            low = t if low is None else min(low, t)
                        x.entries.append((i, t) if ok else v[o:o + 2])
                    a += n
                    j += 1

    # -- layout --
    def length(self, i):
        """(size, alignment)"""
        if i.data:
            mn, op = i.mn, i.op
            if i.entries:
                return 2 * len(i.entries), 2
            if mn in DATA:
                return DATA[mn] * (op.count(",") + 1), DATA[mn]
            if mn in (".space", ".skip", ".zero"):
                return self.number(i, op.split(",")[0]), 1
            if mn in (".align", ".p2align", ".balign"):
                n = self.number(i, op.split(",")[0])
                return 0, n if mn == ".balign" else 1 << n
            if mn in (".ascii", ".asciz", ".string"):
                return len(self.string(i)), 1
            if mn in (".ltorg", ".pool"):
                return 0, 1
            self.fail(i, "%s is not supported here" % mn)
        if i.raw:
            return len(i.raw), len(i.raw) if not self.thumb else 2
        if not self.thumb:
            return 4, 4
        return 4 if i.ref and i.ref[0] == "branch" and i.mn.lower() in ("bl", "blx") else 2, 2

    def number(self, i, text):
        try:
            return int(text.strip().lstrip("#"), 0)
        except ValueError:
            self.fail(i, "'%s' is not a number" % text.strip())

    def string(self, i):
        m = re.match(r'^"(.*)"$', i.op)
        if not m:
            self.fail(i, '%s needs a text in "..."' % i.mn)
        try:
            text = m.group(1).encode("ascii").decode("unicode_escape").encode("latin-1")
        except UnicodeError:
            self.fail(i, "%s can only hold ASCII characters" % i.mn)
        return text + (b"" if i.mn == ".ascii" else b"\0")

    def layout(self, base):
        """Give every line its address; returns the size."""
        pos, at_pool = base, {}
        for k, i in enumerate(self.items):
            n, align = self.length(i)
            pos += -pos % align
            i.at = pos
            pos += n
            if k in self.pools:
                pos += -pos % 4
                for key, _ in self.pools[k]:
                    at_pool[k, key] = pos
                    pos += 4
        self.at_pool = at_pool
        return pos - base

    def settle(self, base):
        """Place the literal pools; returns the size.  `ldr rN, =value` and numbers outside the function get one."""
        self.pools = {}
        for i in self.items:
            i.pool = None
            if i.ref and i.ref[0] == "value":
                self.to_pool(i, len(self.items) - 1, i.ref[1])
        for _ in range(4 * len(self.items) + 8):
            size = self.layout(base)
            for k, i in enumerate(self.items):
                if not i.ref or i.ref[0] not in ("load", "value"):
                    continue
                if i.pool:
                    t = self.at_pool[i.pool]
                else:
                    t = self.target(i, {}, load=True)
                    if t is None or isinstance(i.ref[1], int) and not self.start <= i.ref[1] < self.end and base != self.start:
                        t = None
                if t is not None and self.reaches(i, t):
                    continue
                key = i.pool[1] if i.pool else i.ref[1]
                self.to_pool(i, len(self.items) - 1 if not i.pool and self.near_end(i, base + size) else self.gap(k, i), key)
                break
            else:
                return size
        self.fail(None, "%s: the numbers it loads do not fit near the code; add a line `.ltorg` where the code does not run" % self.name)

    def near_end(self, i, end):
        return end + 4 * len(self.pools.get(len(self.items) - 1, ())) + 8 - i.at < (0x3F0 if self.thumb else 0xFF0 if self.wide(i) else 0xF0)

    def wide(self, i):
        return not re.match(r"^ldr\w*(h|sb|sh|d)$", i.mn.lower().rstrip()) and not re.match(r"^ldr(h|sb|sh|d)", i.mn.lower())

    def reaches(self, i, t):
        if self.thumb:
            return 0 <= t - (i.at + 4 & ~3) <= 1020
        return abs(t - i.at - 8) <= (0xFFF if self.wide(i) else 0xFF)

    def gap(self, k, i):
        """The next place behind line k that code does not run into, close enough for a load."""
        best, table = None, False
        for j in range(k, len(self.items) - 1):
            x = self.items[j]
            if j > k and x.at - i.at > (980 if self.thumb else 0xFC0 if self.wide(i) else 0xE0):
                break
            if not x.data:
                table = bool(re.match(r"^pc\s*,\s*pc\s*,", x.op)) or table and bool(ends(x.mn, x.op))
            if x.mn in (".ltorg", ".pool") or not x.data and ends(x.mn, x.op) and not table:
                if not (i.pool and i.pool[0] == j):
                    best = j
        if best is None:
            self.fail(i, "the number this line loads is too far away; add a line `.ltorg` nearby, where the code does not run")
        return best

    def to_pool(self, i, k, key):
        old = i.pool
        pool = self.pools.setdefault(k, [])
        if key not in [p[0] for p in pool]:
            pool.append((key, None))
        i.pool = k, key
        if old and not any(x.pool == old for x in self.items):
            self.pools[old[0]] = [p for p in self.pools[old[0]] if p[0] != old[1]]

    # -- addresses --
    def moved(self, i, t):
        """New address of the original address t inside this function."""
        for back in range(4):
            x = self.by_addr.get(t - back)
            if x is not None and (not back or x.data and back < DATA.get(x.mn, 0)):
                return x.at + back
        self.fail(i, "`%s` needs the line at 0x%08X, which was deleted" % (i.text(), t))

    def entry(self, i, t):
        """New address of code that is jumped to: where its label stands now, so lines added behind the label run."""
        x = self.labels.get(".loc_%08X" % t)
        return x.at if x is not None else self.moved(i, t)

    def inside(self, a):
        """True if `a` is a number of this function or the middle of an instruction, so no code can continue there."""
        x = self.by_addr.get(a)
        if x is not None:
            return x.data
        return any(b in self.by_addr and a < b + self.length(self.by_addr[b])[0] for b in range(a - 3, a))

    def target(self, i, syms, load=False):
        t = i.ref[1]
        if isinstance(t, str):
            if t in self.labels:
                return self.labels[t].at
            if load and t not in syms:
                if not syms:
                    return i.at + 8         # a label elsewhere: checked when the addresses are known
            return self.value(i, t, syms)
        if not self.start <= t < self.end:
            return t
        return self.entry(i, t) if i.ref[0] == "branch" else self.moved(i, t)

    def value(self, i, text, syms):
        """A number, a label, or a sum of them."""
        total = 0
        parts = re.findall(r"([+-]?)\s*(0[xX][0-9a-fA-F]+|\d+|\.?[A-Za-z_][\w.]*)\s*", text)
        if not parts or "".join(a + b for a, b in parts) != re.sub(r"\s", "", text):
            self.fail(i, "cannot read the value '%s'" % text)
        for sig, p in parts:
            if p in self.labels:
                v = self.labels[p].at
            elif p in syms:
                v = syms[p]
            elif p[0].isdigit():
                try:
                    v = int(p, 0)
                except ValueError:
                    self.fail(i, "cannot read the number '%s'" % p)
            else:
                self.fail(i, "there is no label %s" % p)
            total += -v if sig == "-" else v
        return total

    def word(self, v, item):
        """The value of an original word; an address inside this function follows the code."""
        if self.listing and self.start < v < self.end and v in self.by_addr and not self.by_addr[v].data:
            return self.entry(item, v)
        return v

    # -- output --
    def encode(self, i, syms):
        if i.data:
            if i.entries:
                return b"".join(e if isinstance(e, bytes) else self.distance(i, *e) for e in i.entries)
            if i.mn in DATA:
                n = DATA[i.mn]
                if i.addr is not None:
                    v = int.from_bytes(self.blob.read(i.addr, n), "little")
                    if n == 4 and NAME.match(i.op.split("+")[0].strip()) and not i.op[0].isdigit():
                        v = self.value(i, i.op, syms)
                    return (self.word(v, i) if n == 4 else v).to_bytes(n, "little")
                return b"".join((self.value(i, p, syms) & (1 << 8 * n) - 1).to_bytes(n, "little") for p in i.op.split(","))
            if i.mn in (".space", ".skip", ".zero"):
                return bytes(self.length(i)[0])
            return self.string(i) if i.mn in (".ascii", ".asciz", ".string") else b""
        if i.raw and not i.ref:
            return i.raw
        if not i.ref:
            text = IDENT.sub(lambda m: "0x%x" % (self.labels[m.group(0)].at if m.group(0) in self.labels else syms[m.group(0)])
                             if m.group(0) in self.labels or m.group(0) in syms else m.group(0), i.op)
            return self.assemble(i, "%s %s" % (i.mn, text))
        kind = i.ref[0]
        t = self.at_pool[i.pool] if i.pool else self.target(i, syms)
        raw = i.raw
        if not raw:
            raw = self.skeleton(i, kind, t)
        return retarget(raw, i.at, self.thumb, t, i)

    def skeleton(self, i, kind, t):
        """An edited instruction with any target; retarget() fills in the right one."""
        mn = i.mn.lower()
        if kind == "branch":
            op, cond = BRANCH.match(mn).groups()
            c = COND[cond or ""]
            if self.thumb:
                if op == "b":
                    return (0xE000 if c == 14 else 0xD000 | c << 8).to_bytes(2, "little")
                if c != 14:
                    self.fail(i, "Thumb code has no `%s`" % i.mn)
                return (0xF800F000 if op == "bl" else 0xE800F000).to_bytes(4, "little")
            if op == "blx":
                if c != 14:
                    self.fail(i, "`blx` with a label cannot have a condition")
                return (0xFA000000).to_bytes(4, "little")
            return (c << 28 | (0x0B000000 if op == "bl" else 0x0A000000)).to_bytes(4, "little")
        if kind == "adr":
            reg = REGS.get(i.op.lower())
            c = COND.get(mn[3:])
            if reg is None or c is None or self.thumb and (reg > 7 or c != 14):
                self.fail(i, "cannot assemble `%s`" % i.text())
            return (0xA000 | reg << 8).to_bytes(2, "little") if self.thumb else (c << 28 | 0x028F0000 | reg << 12).to_bytes(4, "little")
        return self.assemble(i, "%s %s, [pc, #%d]" % (i.mn, i.op, 0 if self.thumb else 4))

    def distance(self, i, add, t):
        d = self.entry(i, t) - add.at - 4
        if not -0x8000 <= d < 0x8000:
            raise RangeError(i, d)
        return (d & 0xFFFF).to_bytes(2, "little")

    def assemble(self, i, text):
        try:
            out = armasm.asm(i.at, text, self.thumb)
        except armasm.AsmError as e:
            self.fail(i, "cannot assemble `%s`: %s" % (i.text(), e))
        if len(out) != self.length(i)[0]:
            self.fail(i, "cannot assemble `%s` as one instruction" % i.text())
        return out

    def emit(self, syms):
        """The bytes at self.addr."""
        self.settle(self.addr)
        out = bytearray()
        nop = armasm.NOP[self.thumb]

        def pad(to, code):
            n = to - self.addr - len(out)
            out.extend(nop * (n // len(nop)) if code and n % len(nop) == 0 else bytes(n))
        for k, i in enumerate(self.items):
            pad(i.at, True)
            try:
                out += self.encode(i, syms)
            except RangeError as e:
                self.fail(i, "`%s` cannot reach its target: it is %d bytes away" % (i.text(), abs(e.what)))
            for key, _ in self.pools.get(k, ()):
                pad(self.at_pool[k, key], True)
                out += (self.pool_value(i, key, syms) & 0xFFFFFFFF).to_bytes(4, "little")
        return bytes(out)

    def pool_value(self, i, key, syms):
        if isinstance(key, int):            # copy of an original word
            x = self.by_addr.get(key)
            if x is not None:
                return int.from_bytes(self.encode(x, syms), "little")
            return self.word(int.from_bytes(self.blob.read(key, 4), "little"), i)
        if key in self.labels and any(x.ref and x.ref[0] == "load" and x.pool and x.pool[1] == key for x in self.items):
            return int.from_bytes(self.encode(self.labels[key], syms)[:4], "little")
        return self.value(i, key, syms)

    def copies(self):
        """{original address: [addresses that hold the same instruction or number now]}"""
        out = {}
        for i in self.items:
            if i.addr is not None and (i.data and not i.entries or i.raw and not i.ref):
                out.setdefault(i.addr, []).append(i.at)
        for (_, key), at in self.at_pool.items():
            if isinstance(key, int):
                out.setdefault(key, []).append(at)
        return out


def from_text(b):
    """Unit of a @replace block of src/."""
    items, labels = [], []
    path, line = b["where"].rsplit(":", 1)
    for n, text in enumerate(b["lines"], int(line) + 1):
        text = re.sub(r"\s*(@|//).*", "", text) if '"' not in text else text
        while True:
            m = LABEL.match(text)
            if not m:
                break
            labels.append(m.group(1))
            text = text[m.end():]
        parts = text.split(None, 1)
        if parts:
            items.append(Item(None, parts[0], parts[1].strip() if len(parts) > 1 else "", None, "%s:%d" % (path, n), labels))
            labels = []
    if labels:
        items.append(Item(None, ".space", "0", None, b["where"], labels))
    if not items:
        sys.exit("%s: the block is empty" % b["where"])
    return Unit(b["name"], b["module"], b["addr"], b["size"], b["thumb"], items, b["where"], listing=False)


# --- the rest of the game ---------------------------------------------------------------------------------------------

class References:
    """Every place in the listings that points at another place."""

    def __init__(self, asm_dir, parse):
        self.out, self.span = [], {}            # (module, from, to, kind)
        for mod in sorted(os.listdir(asm_dir)):
            if mod != "arm9" and not mod.startswith("overlay9_"):
                continue
            pieces, labels, thumb = parse(os.path.join(asm_dir, mod))
            self.span[mod] = min(pieces), max(pieces) + 4
            for a, p in pieces.items():
                if isinstance(p, tuple):
                    for n in IDENT.findall(p[2]):
                        if n in labels:
                            self.out.append((mod, a, labels[n], "load" if p[1].startswith("ldr") else "branch"))
                elif a in thumb:
                    r = reference(p, a, thumb[a])
                    if r:
                        self.out.append((mod, a, r[1], r[0]))
                elif len(p) == 4:
                    self.out.append((mod, a, int.from_bytes(p, "little"), "word"))

    def into(self, module, start, end, thumb):
        """(entries, loads): addresses inside [start, end) that code outside jumps or points to / loads numbers from."""
        entries, loads = set(), set()
        lo, hi = self.span[module]
        for mod, a, t, kind in self.out:
            if start <= t < end and not (mod == module and start <= a < end):
                if kind == "word":
                    if t & 1 != thumb:
                        continue                # a number, not the address of code
                    t &= ~1
                if kind in ("word", "branch") and t % (2 if thumb else 4):
                    continue
                if mod != module and self.span[mod][0] < hi and lo < self.span[mod][1]:
                    continue                    # these two overlays are never in memory together
                if kind in ("load", "adr"):
                    loads.add(t & ~3)
                elif t != start:
                    entries.add(t)
        return entries, loads


def jump(a, target, thumb):
    """Code at `a` that continues at `target` without touching a register."""
    if not thumb:
        return (0xEA000000 | (target - a - 8 >> 2) & 0xFFFFFF).to_bytes(4, "little")
    return (b"\xc0\x46" if a % 4 else b"") + b"\x78\x47\xc0\x46" + (0xE51FF004).to_bytes(4, "little") + (target | 1).to_bytes(4, "little")
