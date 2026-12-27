"""Split a disassembled Module into functions, classify and annotate them, and
write the result as logical chunk files (one directory per module).

Classification is heuristic and uses: hardware register access (tracked
through simple constant propagation), BIOS SWI numbers, CP15 use, embedded
strings, tiny-function shapes (thunks, memcpy/memset-like loops), call graph
propagation and address-neighbour smoothing.
"""
import bisect
import json
import os
import re
import shutil
import textwrap
import struct
from collections import Counter

from capstone import arm as carm

MAX_CHUNK = 0x8000
SMALL = {"thunk", "memcpy", "memset", "strlen", "bios"}

SWI = {
    0x00: "SoftReset", 0x01: "RegisterRamReset", 0x03: "WaitByLoop", 0x04: "IntrWait",
    0x05: "VBlankIntrWait", 0x06: "Halt", 0x07: "Sleep", 0x08: "SoundBias", 0x09: "Div",
    0x0B: "CpuSet", 0x0C: "CpuFastSet", 0x0D: "Sqrt", 0x0E: "GetCRC16", 0x0F: "IsDebugger",
    0x10: "BitUnPack", 0x11: "LZ77UnCompWram", 0x12: "LZ77UnCompVram", 0x13: "HuffUnComp",
    0x14: "RLUnCompWram", 0x15: "RLUnCompVram", 0x1F: "CustomPost",
}
SWI_CAT = {0x09: "math", 0x0D: "math", 0x0B: "memcpy", 0x0C: "memcpy", 0x04: "irq", 0x05: "irq",
           0x06: "irq", 0x07: "power", 0x0E: "crc", 0x10: "decompress", 0x11: "decompress",
           0x12: "decompress", 0x13: "decompress", 0x14: "decompress", 0x15: "decompress",
           0x00: "boot", 0x01: "boot", 0x03: "timing"}

# (start, end, description, category) for ARM9 / shared hardware registers
IO_RANGES = [
    (0x04000000, 0x04000060, "Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)", "display"),
    (0x04000060, 0x040000B0, "3D render regs (DISP3DCNT/capture/master bright)", "gx3d"),
    (0x040000B0, 0x040000E0, "DMA0-3 (SAD/DAD/CNT)", "dma"),
    (0x040000E0, 0x040000F0, "DMA fill data", "dma"),
    (0x04000100, 0x04000110, "TIMER0-3", "timer"),
    (0x04000120, 0x04000130, "SIO", "serial"),
    (0x04000130, 0x04000138, "KEYINPUT/KEYCNT", "input"),
    (0x04000138, 0x04000140, "RTC", "rtc"),
    (0x04000180, 0x04000190, "IPC sync/FIFO", "ipc"),
    (0x04000190, 0x040001A0, "IPC FIFO control", "ipc"),
    (0x040001A0, 0x040001C0, "Game card bus (AUXSPICNT/ROMCTRL/commands)", "card"),
    (0x040001C0, 0x040001C8, "SPI bus (touch/firmware/power)", "spi"),
    (0x04000204, 0x04000208, "EXMEMCNT", "memctrl"),
    (0x04000208, 0x04000218, "IME/IE/IF interrupt regs", "irq"),
    (0x04000240, 0x0400024C, "VRAMCNT/WRAMCNT", "vram"),
    (0x04000280, 0x040002C0, "Hardware divider/sqrt", "math"),
    (0x04000300, 0x04000310, "POSTFLG/POWCNT", "power"),
    (0x04000320, 0x04000700, "3D geometry engine (GXFIFO/commands/GXSTAT)", "gx3d"),
    (0x04000400, 0x04000520, "Sound channels / SOUNDCNT (ARM7)", "sound"),
    (0x04001000, 0x04001060, "Engine B display regs", "display"),
    (0x04100000, 0x04100004, "IPC FIFO receive", "ipc"),
    (0x04100010, 0x04100014, "Game card data", "card"),
    (0x04800000, 0x04810000, "WiFi hardware", "wifi_hw"),
    (0x05000000, 0x05000800, "Palette RAM", "gfx_mem"),
    (0x06000000, 0x07000000, "VRAM", "gfx_mem"),
    (0x07000000, 0x07000800, "OAM", "gfx_mem"),
]
# On the ARM7 the 0x04000400.. window is sound; the same addresses are GXFIFO on ARM9.
STRING_HINTS = [
    ("nintendowifi", "wifi_net"), ("http", "wifi_net"), ("udp", "wifi_net"), ("dwc", "wifi_net"),
    ("ssl", "wifi_net"), ("nitro wifi", "wifi_net"), ("backup", "backup"), ("%d", "format"),
    ("%s", "format"), (".nitro", "filesys"), ("rom", "filesys"),
]


def io_info(addr):
    for lo, hi, desc, cat in IO_RANGES:
        if lo <= addr < hi:
            return desc, cat
    return None


def is_ascii_string(data, off):
    end = data.find(b"\0", off, off + 160)
    if end - off < 4 or end < 0:
        return None
    s = data[off:end]
    if all(0x20 <= c < 0x7F or c in (9, 10) for c in s):
        return s.decode("ascii")
    return None


class Func:
    pass


def load_symbols(mname, auto=True):
    """symbols/<module>.sym: '<hex addr> <name>' per line (see export_symbols.py).
    symbols/<module>.auto (written by auto_name.py) is lower priority and optional."""
    root = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "symbols")
    syms = {}
    for ext in (("auto", "sym") if auto else ("sym",)):
        path = os.path.join(root, "%s.%s" % (mname, ext))
        if os.path.exists(path):
            for line in open(path):
                line = line.split("#")[0].split()
                if len(line) >= 2:
                    syms[int(line[0], 16)] = line[1]
    return syms


def load_comments(mname):
    """symbols/<module>.cmt: '<hex addr> <text>' per line, human-written documentation.
    An address that is a function start documents the whole function (several lines are
    kept in order); any other address becomes an inline note on that instruction."""
    path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                        "symbols", mname + ".cmt")
    cmts = {}
    if os.path.exists(path):
        for line in open(path):
            line = line.rstrip("\n")
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            addr, _, text = line.partition(" ")
            cmts.setdefault(int(addr, 16), []).append(text.strip())
    return cmts


def organize(mods, out_root, arm9_name="arm9"):
    """mods: {name: Module}; writes out_root/<name>/*.s and INDEX.txt"""
    arm9 = mods.get(arm9_name)
    infos = {}
    names = {}  # (modname, addr) -> func name
    for mname, m in mods.items():
        infos[mname] = build_functions(m, mname, arm9)
    # global call graph / classification passes per module
    for mname, m in mods.items():
        funcs = infos[mname]
        by_addr = {f.addr: f for f in funcs}
        callers = Counter()
        for f in funcs:
            for t in f.callee_addrs:
                callers[(mname if m.inside(t) else arm9_name, t)] += 1
        for f in funcs:
            f.n_callers = callers[(mname, f.addr)]
        propagate(funcs, by_addr)
        smooth(funcs)
    for mname, m in mods.items():
        syms = load_symbols(mname)
        manual = load_symbols(mname, auto=False)
        cmts = load_comments(mname)
        used = set()
        for f in infos[mname]:
            f.doc = cmts.pop(f.addr, [])
            for a in [a for a in cmts if f.addr < a < f.end]:
                f.notes[a] = " ".join(cmts.pop(a))
            f.name = syms.get(f.addr) or make_name(f, mods[mname])
            if f.addr in syms:
                make_name(f, mods[mname])
            f.name = pascal(f.name)
            if f.name in used:
                f.name += "_%08X" % f.addr
            used.add(f.name)
            f.named = f.addr in manual
            names[(mname, f.addr)] = f.name

    def resolve(mname, addr):
        m = mods[mname]
        if m.inside(addr):
            return names.get((mname, addr))
        if arm9 is not None and arm9.inside(addr):
            return names.get((arm9_name, addr))
        return None

    dump = {}
    for mname, m in mods.items():
        dump[mname] = [dict(addr=f.addr, size=f.end - f.addr, name=f.name, named=f.named, cat=f.cat,
                            callers=f.n_callers, strings=[clean(x[:60]) for x in dict.fromkeys(f.strings)][:6],
                            callees=[c for c in f.callee_addrs], io=sorted(f.io), loops=bool(f.loops))
                       for f in infos[mname]]
    os.makedirs("build", exist_ok=True)
    json.dump(dump, open("build/func_info.json", "w"))
    for mname, m in mods.items():
        write_module(m, mname, infos[mname], resolve, out_root, arm9)


# ----------------------------------------------------------------- analysis

def prepare(m):
    """Mark covered bytes and find which decoded instructions the linear
    listing really emits (overlapping decodes are dropped)."""
    m._covered = bytearray(len(m.data))
    for a, (sz, t, i) in m.insns.items():
        for k in range(sz):
            m._covered[a - m.base + k] = 1
    m.emitted = set()
    a = m.base
    cov = m._covered
    while a < m.end:
        if a in m.insns:
            m.emitted.add(a)
            a += m.insns[a][0]
        elif a % 4 == 0 and a + 4 <= m.end and not cov[a - m.base:a - m.base + 4].count(1):
            a += 4
        elif a % 2 == 0 and a + 2 <= m.end and not cov[a - m.base:a - m.base + 2].count(1):
            a += 2
        else:
            a += 1


def build_functions(m, mname, arm9):
    prepare(m)
    order = sorted(m.emitted)
    starts = sorted(a for a in m.funcs if a in m.emitted)
    funcs = []
    for idx, a in enumerate(starts):
        nxt = starts[idx + 1] if idx + 1 < len(starts) else m.end
        f = Func()
        f.addr, f.seg_end, f.thumb = a, nxt, m.insns[a][1]
        # instructions belonging to this function: everything decoded before the next entry
        lo = bisect.bisect_left(order, a)
        hi = bisect.bisect_left(order, nxt)
        insn_addrs = order[lo:hi]
        code_end = a
        for ia in insn_addrs:
            code_end = max(code_end, ia + m.insns[ia][0])
        # literal pool tail referenced by this function
        keep = code_end
        for ia in insn_addrs:
            lit = m.lit_refs.get(ia)
            if lit is not None and lit >= code_end:
                keep = max(keep, lit + 4)
        keep = min(keep, nxt)
        if nxt - keep <= 3:
            keep = nxt  # alignment padding
        f.end = keep
        f.insn_addrs = insn_addrs
        analyze_func(f, m, arm9)
        funcs.append(f)
    return funcs


def addr_in(m, a):
    return m.inside(a)


def analyze_func(f, m, arm9):
    f.io = {}  # description -> category
    f.io_cats = Counter()
    f.swis = []
    f.cp15 = False
    f.strings = []
    f.callee_addrs = []
    f.loops = False
    f.loads = f.stores = f.mul = 0
    f.n_insns = len(f.insn_addrs)
    consts = {}
    f.notes = {}  # insn addr -> note text
    for ia in f.insn_addrs:
        sz, t, i = m.insns[ia]
        base = i.mnemonic.split(".")[0]
        ops = i.operands
        if ia in m.calls:
            f.callee_addrs.append(m.calls[ia])
        if base.startswith("b") and ops and ops[0].type == carm.ARM_OP_IMM and not base.startswith(("bic", "bfc", "bfi")):
            if ops[0].imm <= ia and ops[0].imm >= f.addr and ia not in m.calls:
                f.loops = True
        if base in ("swi", "svc") and ops:
            n = ops[0].imm
            if not t and n > 0xFF:
                n >>= 16
            f.swis.append(n)
            f.notes[ia] = "BIOS %s" % SWI.get(n, "swi_%02X" % n)
        if base in ("mcr", "mrc", "mcr2", "mrc2", "mcrr", "mrrc") and "p15" in i.op_str:
            f.cp15 = True
            f.notes[ia] = "CP15 system control (cache/MPU/TCM)"
        if base.startswith("ldm") or base.startswith("pop"):
            f.loads += 1
        if base.startswith("stm") or base.startswith("push"):
            f.stores += 1
        if base.startswith("ldr"):
            f.loads += 1
        if base.startswith("str"):
            f.stores += 1
        if base.startswith(("mul", "mla", "smul", "umul", "smla")):
            f.mul += 1
        # constants
        val = None
        dst = ops[0].reg if ops and ops[0].type == carm.ARM_OP_REG else None
        if base.startswith("ldr") and ia in m.lit_refs and dst is not None:
            lit = m.lit_refs[ia]
            val = m.word(lit)
            note_value(f, ia, val, m, arm9)
        elif base.startswith(("mov", "mvn")) and dst is not None and len(ops) > 1:
            if ops[1].type == carm.ARM_OP_IMM:
                val = ops[1].imm & 0xFFFFFFFF
                if base.startswith("mvn"):
                    val = ~val & 0xFFFFFFFF
            elif ops[1].type == carm.ARM_OP_REG and ops[1].reg in consts:
                val = consts[ops[1].reg]
        elif base.startswith(("lsl", "lsr")) and dst is not None and len(ops) >= 2:
            sreg = ops[1].reg if ops[1].type == carm.ARM_OP_REG else dst
            if sreg in consts and ops[-1].type == carm.ARM_OP_IMM:
                s = ops[-1].imm
                val = ((consts[sreg] << s) if base.startswith("lsl") else (consts[sreg] >> s)) & 0xFFFFFFFF
        elif base.startswith(("add", "orr")) and dst is not None and len(ops) >= 2:
            srcs = [o for o in ops[1:] if o.type == carm.ARM_OP_REG]
            imms = [o for o in ops[1:] if o.type == carm.ARM_OP_IMM]
            if len(ops) == 2:
                srcs = [ops[0]] + srcs
            if srcs and srcs[0].reg in consts and imms:
                val = (consts[srcs[0].reg] + imms[0].imm) & 0xFFFFFFFF if base.startswith("add") else consts[srcs[0].reg] | imms[0].imm
        if dst is not None:
            if val is not None:
                consts[dst] = val
                hit_io(f, ia, val)
            elif not base.startswith(("cmp", "cmn", "tst", "teq", "str", "push", "stm")):
                consts.pop(dst, None)
        # register-offset memory accesses
        for o in ops:
            if o.type == carm.ARM_OP_MEM and o.mem.base in consts and o.mem.index == 0:
                hit_io(f, ia, (consts[o.mem.base] + o.mem.disp) & 0xFFFFFFFF)
    f.callee_addrs = list(dict.fromkeys(f.callee_addrs))
    f.size = f.end - f.addr
    f.cat = classify(f, m)
    f.inferred = False


def hit_io(f, ia, v):
    info = io_info(v)
    if info:
        desc, cat = info
        f.io[desc] = cat
        f.io_cats[cat] += 1
        f.notes.setdefault(ia, "HW: %s" % desc)


def note_value(f, ia, v, m, arm9):
    hit_io(f, ia, v)
    for mod in (m, arm9):
        if mod is None:
            continue
        if mod.inside(v):
            s = is_ascii_string(mod.data, v - mod.base)
            if s and ia not in f.notes:
                f.strings.append(s)
                f.notes[ia] = 'string "%s"' % clean(s[:48])
            elif ia not in f.notes and (v & ~1) in mod.funcs:
                f.notes[ia] = "func pointer"
            elif ia not in f.notes and mod.base <= v < mod.end:
                f.notes[ia] = "ptr 0x%08X" % v
            return


def clean(s):
    return s.replace("@", "(at)").replace("\n", "\\n").replace("\t", "\\t").replace("|", "/")


def classify(f, m):
    if f.io_cats:
        # a function touching hardware is classed by its dominant register group
        return f.io_cats.most_common(1)[0][0]
    if f.swis:
        return SWI_CAT.get(f.swis[0], "bios")
    if f.cp15:
        return "cache_mpu"
    for s in f.strings:
        low = s.lower()
        for key, cat in STRING_HINTS:
            if key in low:
                return cat
    return "unknown"


def propagate(funcs, by_addr):
    for _ in range(3):
        for f in funcs:
            if f.cat != "unknown" or not f.callee_addrs or len(f.callee_addrs) > 4:
                continue
            cats = {by_addr[c].cat for c in f.callee_addrs if c in by_addr and by_addr[c].cat != "unknown"}
            if len(cats) == 1:
                f.cat = cats.pop()
                f.inferred = True


def smooth(funcs):
    for _ in range(2):
        for k in range(1, len(funcs) - 1):
            f = funcs[k]
            if f.cat == "unknown" and funcs[k - 1].cat == funcs[k + 1].cat and funcs[k - 1].cat != "unknown":
                f.cat = funcs[k - 1].cat
                f.inferred = True


def shape(f, m):
    """Describe small-function shapes. Returns (kind, text) or None."""
    if f.n_insns <= 3 and f.insn_addrs:
        last = m.insns[f.insn_addrs[-1]][2]
        b = last.mnemonic.split(".")[0]
        if f.swis and f.n_insns <= 3:
            return "bios", "Thin wrapper around BIOS call %s" % SWI.get(f.swis[0], "?")
        if (b == "b" and last.operands and last.operands[0].type == carm.ARM_OP_IMM) or b == "bx" or (b.startswith("ldr") and "pc" in last.op_str.split(",")[0]):
            return "thunk", "Thunk/veneer: forwards control to another routine"
    if f.n_insns <= 40 and not f.callee_addrs and f.loops and not f.io:
        if f.loads and f.stores:
            return "memcpy", "Small leaf loop that loads and stores memory (memcpy/copy-style)"
        if f.stores:
            return "memset", "Small leaf loop that only stores memory (memset/fill-style)"
        if f.loads:
            return "strlen", "Small leaf loop that only reads memory (strlen/compare/scan-style)"
    return None


def pascal(name):
    """snake_case -> PascalCase; 8-digit hex address suffixes stay as _XXXXXXXX."""
    parts = name.split("_")
    return "".join(("_" + p) if re.fullmatch(r"[0-9A-F]{8}", p) else p[:1].upper() + p[1:] for p in parts)


def make_name(f, m):
    sh = shape(f, m)
    f.shape = sh
    if m.entries and f.addr in [e & ~1 for e in m.entries]:
        return m.name + "_entry"
    if sh and sh[0] == "bios":
        return "bios_%s_%08X" % (SWI.get(f.swis[0], "swi").lower(), f.addr)
    if sh and sh[0] == "thunk":
        return "thunk_%08X" % f.addr
    if sh and f.cat == "unknown":
        f.cat = sh[0]
        return "%s_%08X" % (sh[0], f.addr)
    pref = {"unknown": "sub"}.get(f.cat, f.cat)
    return "%s_%08X" % (pref, f.addr)


# ------------------------------------------------------------------ output

def summary(f, m, resolve, mname):
    parts = []
    sh = f.shape
    if sh:
        parts.append(sh[1])
    if f.io:
        parts.append("Accesses hardware: " + "; ".join(sorted(f.io)))
    if f.swis:
        parts.append("BIOS calls: " + ", ".join(sorted({SWI.get(s, "swi_%02X" % s) for s in f.swis})))
    if f.cp15:
        parts.append("Uses CP15 (cache/MPU/TCM control)")
    if f.strings:
        parts.append("References strings: " + " | ".join('"%s"' % clean(s[:40]) for s in list(dict.fromkeys(f.strings))[:3]))
    if f.mul:
        parts.append("Uses multiply instructions")
    if not f.callee_addrs and f.n_insns > 3:
        parts.append("Leaf function (calls nothing)")
    if f.loops:
        parts.append("Contains a loop")
    if not parts:
        parts.append("General logic (not yet identified)")
    return parts


def render_range(m, mname, a, b, resolve, notes, start_mode=None):
    out = []
    covered = m._covered
    mode = start_mode
    while a < b:
        off = a - m.base
        if a in m.insns and covered[off]:
            sz, t, i = m.insns[a]
            if t != mode:
                out.append("\t.thumb" if t else "\t.arm")
                mode = t
            if a in m.labels and not (a in m.funcs):
                out.append("%s:" % local_label(a))
            op = i.op_str
            base = i.mnemonic.split(".")[0]
            if base.startswith("b") and i.operands and i.operands[0].type == carm.ARM_OP_IMM and not base.startswith(("bic", "bfc", "bfi")):
                tgt = i.operands[0].imm
                nm = resolve(mname, tgt) if tgt in m.funcs or not m.inside(tgt) else None
                if nm:
                    op = nm
                elif tgt in m.labels:
                    op = local_label(tgt)
                elif not m.inside(tgt):
                    nm = resolve(mname, tgt)
                    op = nm or op
            raw = m.data[off:off + sz].hex()
            note = notes.get(a)
            if note:
                out.append("\t; " + note)
            out.append("\t%-8s %-24s ; %08X %s" % (i.mnemonic, op, a, raw))
            a += sz
            continue
        if a in m.labels and a not in m.funcs:
            out.append("%s:" % local_label(a))
        if a % 4 == 0 and a + 4 <= b and not covered[off:off + 4].count(1):
            w = m.word(a)
            n = data_note(m, mname, w, resolve)
            if n:
                out.append("\t; " + n)
            out.append("\t.word    0x%08X          ; %08X" % (w, a))
            a += 4
        elif a % 2 == 0 and a + 2 <= b and not covered[off:off + 2].count(1):
            out.append("\t.hword   0x%04X              ; %08X" % (m.hword(a), a))
            a += 2
        else:
            out.append("\t.byte    0x%02X                ; %08X" % (m.data[off], a))
            a += 1
    return out


def local_label(a):
    return ".loc_%08X" % a


def data_note(m, mname, w, resolve):
    info = io_info(w)
    if info:
        return "HW: %s" % info[0]
    t = w & ~1
    if m.inside(t) and (t in m.funcs):
        nm = resolve(mname, t)
        if nm:
            return "func pointer -> %s" % nm
    elif m.inside(w) and w >= m.base:
        s = is_ascii_string(m.data, w - m.base)
        if s:
            return 'ptr to string "%s"' % clean(s[:48])
    return None


def write_module(m, mname, funcs, resolve, out_root, arm9):
    # build segments over the whole address space
    segs = []  # (start, end, kind, func)
    pos = m.base
    for f in funcs:
        if f.addr > pos:
            segs.append((pos, f.addr, "data", None))
        segs.append((f.addr, f.end, "func", f))
        pos = f.end
    if pos < m.end:
        segs.append((pos, m.end, "data", None))
    # merge small data segments into the previous function segment
    merged = []
    for s in segs:
        if s[2] == "data" and merged and s[1] - s[0] < 0x200 and merged[-1][2] == "func":
            p = merged.pop()
            merged.append((p[0], s[1], "func", p[3]))
            p[3].end = s[1]
        else:
            merged.append(s)
    segs = merged
    mdir = os.path.join(out_root, mname)
    shutil.rmtree(mdir, ignore_errors=True)
    os.makedirs(mdir, exist_ok=True)
    # group into chunks
    chunks = []
    cur = None
    for s in segs:
        cat = s[3].cat if s[2] == "func" else ("secure_area" if (s[0] == m.base and mname == "arm9") else "data")
        if cur and s[2] == "func" and cur["cat"] not in ("data", "secure_area") and cat in SMALL and s[1] - cur["start"] <= MAX_CHUNK:
            cur["segs"].append(s)
            cur["end"] = s[1]
        elif cur and cur["cat"] == cat and s[1] - cur["start"] <= MAX_CHUNK and cat not in ("data", "secure_area"):
            cur["segs"].append(s)
            cur["end"] = s[1]
        elif cur and cur["cat"] == cat == "data" and s[1] - cur["start"] <= MAX_CHUNK:
            cur["segs"].append(s)
            cur["end"] = s[1]
        else:
            cur = {"cat": cat, "start": s[0], "end": s[1], "segs": [s]}
            chunks.append(cur)
    chunks = merge_small(chunks)
    index = []
    for n, c in enumerate(chunks):
        fname = "%s/%s_%08X.s" % (c["cat"], c["cat"], c["start"])
        c["file"] = fname
        lines = ["; %s  0x%08X-0x%08X  (%s)" % (fname, c["start"], c["end"], c["cat"]),
                 "; " + CATEGORY_DESC.get(c["cat"], "Code grouped by address proximity.") + " Categories are heuristic.",
                 "", "\t.text", ""]
        for (a, b, kind, f) in c["segs"]:
            if kind == "func":
                lines += func_header(f, m, mname, resolve)
                lines += render_range(m, mname, a, b, resolve, f.notes)
                lines.append("")
                index.append("%08X %6X %-10s %s" % (a, b - a, f.cat, f.name))
            else:
                lines.append("; data block 0x%08X-0x%08X (%d bytes, not recognised as code)" % (a, b, b - a))
                lines += render_range(m, mname, a, b, resolve, {})
                lines.append("")
                index.append("%08X %6X %-10s %s" % (a, b - a, "data", "data_%08X" % a))
        os.makedirs(os.path.dirname(os.path.join(mdir, fname)), exist_ok=True)
        open(os.path.join(mdir, fname), "w").write("\n".join(lines) + "\n")
    with open(os.path.join(mdir, "main.s"), "w") as fh:
        fh.write("; %s: every source file in address order (like pokecrystal's main.asm).\n" % mname)
        fh.write("; Files are grouped into one directory per subsystem.\n\n")
        for c in chunks:
            fh.write('\t.include "%s"\n' % c["file"])
    with open(os.path.join(mdir, "INDEX.txt"), "w") as fh:
        fh.write("# %s: addr size category name\n" % mname)
        fh.write("\n".join(index) + "\n")
        fh.write("\n# files\n")
        for c in chunks:
            fh.write("%s  0x%08X-0x%08X %s\n" % (c["file"], c["start"], c["end"], c["cat"]))
    print("%-16s %5d functions -> %3d chunk files" % (mname, len(funcs), len(chunks)))


MIN_CHUNK = 0x1800
MIN_KNOWN = 0x400
HARD_CAP = 0x10000


def dominant(c):
    w = Counter()
    for a, b, kind, f in c["segs"]:
        if kind == "func" and f.cat not in SMALL:
            w[f.cat] += b - a
    return w.most_common(1)[0][0] if w else c["cat"]


def merge_small(chunks):
    """Absorb tiny chunks into their larger neighbour so files stay meaningful."""
    fixed = ("data", "secure_area")
    changed = True
    while changed:
        changed = False
        for i, c in enumerate(chunks):
            limit = MIN_CHUNK if c["cat"] == "unknown" else MIN_KNOWN
            if c["cat"] in fixed or c["end"] - c["start"] >= limit:
                continue
            cands = [j for j in (i - 1, i + 1) if 0 <= j < len(chunks) and chunks[j]["cat"] not in fixed
                     and chunks[j]["end"] - chunks[j]["start"] + c["end"] - c["start"] <= HARD_CAP]
            if not cands:
                continue
            j = max(cands, key=lambda k: chunks[k]["end"] - chunks[k]["start"])
            lo, hi = sorted((i, j))
            a, b = chunks[lo], chunks[hi]
            merged = {"cat": "", "start": a["start"], "end": b["end"], "segs": a["segs"] + b["segs"]}
            big = a if a["end"] - a["start"] >= b["end"] - b["start"] else b
            small = b if big is a else a
            # a small unknown chunk never changes the name of a recognised neighbour
            merged["cat"] = big["cat"] if (small["cat"] == "unknown" or big["cat"] != "unknown") else small["cat"]
            chunks[lo:hi + 1] = [merged]
            changed = True
            break
    return chunks


def func_header(f, m, mname, resolve):
    """pokecrystal style: 'Name::' followed by a ';' description, no banner."""
    callees = [resolve(mname, c) or "0x%08X" % c for c in f.callee_addrs[:8]]
    lines = ["", "%s::" % f.name]
    docs = list(getattr(f, "doc", []))
    if docs:
        lines += ["; " + w for d in docs for w in textwrap.wrap(d, 76) or [""]]
    else:
        lines += ["; " + p for p in summary(f, m, resolve, mname)]
    lines.append("; %s at 0x%08X, 0x%X bytes%s" % ("thumb" if f.thumb else "arm", f.addr, f.end - f.addr,
                                               ", class: " + f.cat if f.cat != "unknown" else ""))
    if callees:
        lines.append("; calls: " + ", ".join(callees) + (" ..." if len(f.callee_addrs) > 8 else ""))
    lines.append("; called from %d known site(s)" % f.n_callers)
    return lines


CATEGORY_DESC = {
    "secure_area": "Secure-area header/data at start of ARM9 (not executable code).",
    "data": "Data not recognised as code: tables, strings, graphics/audio constants, literal pools.",
    "display": "Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending.",
    "gx3d": "3D geometry/rendering engine setup and command submission.",
    "dma": "DMA channel programming and transfers.",
    "timer": "Hardware timers.",
    "input": "Key input (buttons) polling.",
    "ipc": "Inter-processor communication (ARM9<->ARM7 FIFO/sync).",
    "card": "Game card bus access.",
    "spi": "SPI bus (touch screen, firmware, power management chip).",
    "irq": "Interrupt control and waiting (IME/IE/IF, IntrWait/Halt).",
    "vram": "VRAM/WRAM bank mapping.",
    "math": "Math helpers (hardware divider/sqrt, BIOS Div/Sqrt, multiply routines).",
    "power": "Power control.",
    "memctrl": "Memory control (EXMEMCNT).",
    "sound": "Sound hardware (ARM7).",
    "rtc": "Real-time clock.",
    "serial": "Serial I/O.",
    "wifi_hw": "WiFi hardware access.",
    "wifi_net": "Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings).",
    "gfx_mem": "Direct access to palette RAM, VRAM or OAM.",
    "cache_mpu": "CP15 cache, protection unit and TCM control.",
    "memcpy": "Memory copy/fill helpers.",
    "memset": "Memory fill helpers.",
    "strlen": "String/memory scan helpers.",
    "decompress": "BIOS decompression wrappers (LZ77/RLE/Huffman).",
    "crc": "CRC calculation.",
    "boot": "Boot/start-up and reset code.",
    "bios": "BIOS call wrappers.",
    "thunk": "Thunks/veneers forwarding to other functions.",
    "backup": "Save-data (backup) library.",
    "format": "Text formatting (printf-style) helpers.",
    "filesys": "ROM file-system access.",
    "timing": "Delay/wait loops.",
    "unknown": "Game/library logic not yet identified; grouped by address proximity.",
}
