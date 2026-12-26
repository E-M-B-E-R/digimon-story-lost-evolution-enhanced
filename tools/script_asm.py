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
  .byte 0x1, 2                   raw bytes (only the odd tail of a file)
Operands are decimal or 0x hex numbers, `v0`..`v7` (script variables) or a label (jump targets).
Text after `;` is a comment.

Editing rules:
  * Operands and same-size instruction swaps can be done anywhere.
  * A label named after an original offset (L0044) must stay at that offset: the engine starts some
    blocks by address without any reference from the script, so original code cannot move.
  * To add code, put it after the last original instruction and before the `.data` line, under a label
    of your own (e.g. `my_hook:`), and jump to it from an existing instruction.  The assembler moves the
    data tables after it and updates the two header words that locate them.
"""
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import script_dis  # noqa: E402
from script_ops import OPS, extra_args  # noqa: E402

DEFAULT_DIR = os.path.join(ROOT, "data", "scripts")
PAK_NAME = "SCRIPT_DATA_ROM.PAK"
VAR_LIMIT = -0x7FFFFFF8
MASK = 0xFFFFFFFF
WORDS_PER_LINE = 8


def _num(v):
    if v < VAR_LIMIT:
        return "v%d" % (v + 0x80000000)
    if v < 0:
        return str(v)
    return "0x%X" % v if v > 9 else str(v)


def mnemonic(op):
    name = OPS[op][0]
    return "%s_%d" % (name, op) if name else "op%d" % op


def disassemble(raw):
    s = script_dis.Script(raw)
    labels = {pc for pc in s.labels if pc in s.insns}
    out = ["; script source, see tools/script_asm.py"]
    pc = 0
    while pc < len(raw):
        if pc == s.code_end:
            out.append(".data")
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
        toks = [t.strip() for t in rest.split(",") if t.strip()]
        if head == ".data":
            items.append(("data", n))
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
    return bytes(out)


def _entries(ex):
    d = os.path.join(ex, "pak", "SCRIPT_DATA_ROM")
    for f in sorted(os.listdir(d)):
        raw = open(os.path.join(d, f), "rb").read()
        if raw[:4] == b"daeh":
            yield int(f[:4]), raw


def export(ex, out):
    os.makedirs(out, exist_ok=True)
    n = 0
    for idx, raw in _entries(ex):
        text = disassemble(raw)
        if assemble(text) != raw:
            sys.exit("script %d does not round-trip" % idx)
        open(os.path.join(out, "%04d.s" % idx), "w").write(text)
        n += 1
    print("wrote %d scripts to %s" % (n, out))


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


def apply(rom, src=DEFAULT_DIR):
    if not os.path.isdir(src):
        return False
    p = rom.pak(PAK_NAME)
    for f in sorted(os.listdir(src)):
        if not f.endswith(".s"):
            continue
        idx = int(f[:4])
        try:
            data = assemble(open(os.path.join(src, f)).read(), f)
        except ValueError as e:
            sys.exit(str(e))
        if len(data) > MAX_SCRIPT_SIZE:
            sys.exit("%s: %d bytes exceeds the engine's script buffer (%d bytes)" % (f, len(data), MAX_SCRIPT_SIZE))
        p.entries[idx][:] = data
    return p.dirty()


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
