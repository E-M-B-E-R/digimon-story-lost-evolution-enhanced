#!/usr/bin/env python3
"""Disassemble event scripts from SCRIPT_DATA_ROM.PAK entries.

File layout ("daeh" header):
    "daeh", u32 entry_pc, u32 code_end, u32 file_size, ...
Code is a stream of u32 words: opcode followed by its operands. Operands whose
value is below -0x7FFFFFF8 are local variable references (v0..v7). Jump and
spawn operands are byte offsets into the same file. Data tables live in the
same file, so the code is found by recursive descent from the entry point.

Usage:
    script_dis.py <file.bin> [...]          disassemble to stdout
    script_dis.py --check <dir-or-files>    report decode problems only
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from script_ops import MSG_ARGS, OPS, TERMINATORS, extra_args  # noqa: E402
import pak  # noqa: E402

VAR_LIMIT = -0x7FFFFFF8


PAGE = 200
_packs = {}
MSG_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "extracted", "data", "MSG")


def msg_text(pack, mid):
    """Return the string for a message id, or None if the pack is unavailable."""
    if pack not in _packs:
        path = os.path.join(MSG_DIR, "MESPAK%02d.PAK" % pack)
        if not os.path.exists(path):
            _packs[pack] = None
        else:
            d = open(path, "rb").read()
            _packs[pack] = (d, pak.entries(d), {})
    ent = _packs[pack]
    if ent is None or mid < 0:
        return None
    d, es, cache = ent
    page = mid // PAGE
    if page >= len(es):
        return None
    if page not in cache:
        cache[page] = pak.read_entry(d, es[page])
    b = cache[page]
    if mid % PAGE >= struct.unpack_from("<I", b, 4)[0]:
        return None
    o = struct.unpack_from("<I", b, 8 + (mid % PAGE) * 4)[0]
    return b[o:b.index(0, o)].decode("cp932", "replace")


def fmt_arg(v, is_addr):
    if v < VAR_LIMIT:
        return "v%d" % (v + 0x80000000)
    if is_addr:
        return "L%04X" % v
    if v < 0:
        return str(v)
    return "0x%X" % v if v > 9 else str(v)


class Script:
    def __init__(self, data):
        if data[:4] != b"daeh":
            raise ValueError("not a script file")
        self.data = data
        self.entry, self.code_end, self.size = struct.unpack_from("<3I", data, 4)
        self.insns = {}  # pc -> (op, args)
        self.labels = set()
        self.errors = []
        self.spec = set()
        self.cover = set()
        self.journal = []
        self._walk()

    def word(self, pc):
        return struct.unpack_from("<i", self.data, pc)[0]

    def decode(self, pc):
        op = struct.unpack_from("<I", self.data, pc)[0]
        if op not in OPS:
            return None
        name, n, addrs = OPS[op]
        if pc + 4 + 4 * n > len(self.data):
            return None
        args = [self.word(pc + 4 + 4 * i) for i in range(n)]
        extra = extra_args(op, args)
        if pc + 4 + 4 * (n + extra) > len(self.data):
            return None
        args += [self.word(pc + 4 + 4 * (n + i)) for i in range(extra)]
        return op, args

    def _walk(self):
        self._flow([self.entry])
        self.labels.add(self.entry)
        self._speculate()

    def _speculate(self):
        # Entry points that nothing in the file references (they are reached by
        # the engine through position/event tables) follow a terminator, so try
        # decoding every gap word by word; keep a gap only if it decodes cleanly.
        pc = self.entry
        while pc < self.code_end:
            if pc in self.insns:
                pc += 4 + 4 * len(self.insns[pc][1])
                continue
            n_before = len(self.errors)
            self.journal = []
            labels_before = set(self.labels)
            self._flow([pc])
            if len(self.errors) > n_before or self.insns.get(pc) is None:
                for j in self.journal:
                    for w in range(j, j + 4 + 4 * len(self.insns[j][1]), 4):
                        self.cover.discard(w)
                    del self.insns[j]
                self.labels = labels_before
                del self.errors[n_before:]
                pc += 4
            else:
                self.labels.add(pc)
                self.spec.add(pc)

    def _flow(self, work):
        while work:
            pc = work.pop()
            while pc not in self.insns:
                if pc < 0 or pc % 4 or pc >= self.code_end:
                    self.errors.append("jump target %04X outside code" % pc)
                    break
                ins = self.decode(pc)
                if ins is None:
                    self.errors.append("bad opcode at %04X" % pc)
                    break
                op, args = ins
                words = range(pc, pc + 4 + 4 * len(args), 4)
                if any(w in self.cover for w in words):
                    self.errors.append("overlapping instruction at %04X" % pc)
                    break
                self.insns[pc] = ins
                self.journal.append(pc)
                self.cover.update(words)
                for i in OPS[op][2]:
                    t = args[i]
                    if t >= VAR_LIMIT and t != 0 and t not in self.labels:
                        self.labels.add(t)
                        work.append(t)
                if op in TERMINATORS:
                    break
                pc += 4 + 4 * len(args)

    def lines(self):
        out = [
            "; entry L%04X  code_end %04X  size %d" % (self.entry, self.code_end, self.size)
        ]
        pc = 0
        data = self.data
        while pc < len(data):
            if pc in self.insns:
                if pc in self.labels:
                    out.append("L%04X:%s" % (pc, "  ; not referenced in this file" if pc in self.spec else ""))
                op, args = self.insns[pc]
                name = OPS[op][0]
                mnem = "%s_%d" % (name, op) if name else "op%d" % op
                addrs = OPS[op][2]
                a = ", ".join(fmt_arg(v, i in addrs) for i, v in enumerate(args))
                out.append("    %-22s %s" % (mnem, a) if a else "    %s" % mnem)
                if op in MSG_ARGS:
                    pack, idxs = MSG_ARGS[op]
                    for i in idxs:
                        t = msg_text(pack, args[i]) if args[i] >= VAR_LIMIT else None
                        if t is not None:
                            out.append("        ; [%d] %s" % (args[i], t.replace("\n", " / ")))
                pc += 4 + 4 * len(args)
            else:
                end = pc
                while end < len(data) and end not in self.insns:
                    end += 4
                if pc < self.entry or pc >= self.code_end:
                    out.append("; data %04X..%04X" % (pc, min(end, len(data))))
                else:
                    out.append("; unreached %04X..%04X" % (pc, min(end, len(data))))
                pc = end
        return out


def main():
    args = sys.argv[1:]
    check = False
    if args and args[0] == "--check":
        check = True
        args = args[1:]
    files = []
    for a in args:
        if os.path.isdir(a):
            files += sorted(os.path.join(a, f) for f in os.listdir(a))
        else:
            files.append(a)
    bad = 0
    for f in files:
        data = open(f, "rb").read()
        try:
            s = Script(data)
        except ValueError:
            continue
        if check:
            if s.errors:
                bad += 1
                print("%s: %s" % (f, "; ".join(s.errors[:3])))
        else:
            print("; ==== %s" % f)
            print("\n".join(s.lines()))
    if check:
        print("%d files with errors" % bad)


if __name__ == "__main__":
    main()
