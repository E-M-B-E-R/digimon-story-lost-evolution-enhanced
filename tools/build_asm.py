#!/usr/bin/env python3
"""Build a ROM from the asm/ sources.

Also applies the code hooks in src/ (hooks.py), data/encounters.txt (data_text.py) and data/gifts.txt (gifts.py) and data/species.txt (species_data.py), data/evolution.txt (evolution_data.py).

Usage: build_asm.py <base.nds> <out.nds> [asm_dir]

Every module (arm9, overlay9_NNNN) is reassembled from its listing and written back
into the base ROM; modules whose bytes did not change are left untouched, so an
unmodified tree reproduces the original ROM exactly.

Editing rules
  * `.word` / `.hword` / `.byte` lines: just change the value.
  * Instruction lines carry the original encoding after the address
    (`; 02000220 0bdf`).  To change an instruction, edit its text and DELETE the
    hex bytes (keep `; 02000220`).  The line is then assembled with keystone and must
    keep the same size as the original (use `nop` to pad).
  * Labels (`Name::`, `.loc_XXXXXXXX`) may be used as operands of edited lines.
"""
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(__file__))
import keystone as ks  # noqa: E402
from rompatch import Rom  # noqa: E402
import data_text  # noqa: E402
import gifts  # noqa: E402
import item_gifts  # noqa: E402
import script_asm  # noqa: E402
import species_data  # noqa: E402
import enemy_data  # noqa: E402
import item_data  # noqa: E402
import skill_data  # noqa: E402
import shop_data  # noqa: E402
import quest_data  # noqa: E402
import item_effect_data  # noqa: E402
import evolution_data  # noqa: E402
import evolution_req_data  # noqa: E402
import battles  # noqa: E402

INSN = re.compile(r"^\s+(\S+)(?:\s+(.*?))?\s*; ([0-9A-F]{8})(?: ([0-9a-f]+))?$")
LABEL = re.compile(r"^(\.?[A-Za-z_][\w.]*)::?$")
IDENT = re.compile(r"\.?[A-Za-z_][\w.]*")


def parse_module(moddir):
    """Return (pieces, labels).  pieces: addr -> bytes | ('asm', mnemonic, operands, thumb)."""
    files = sorted(os.path.join(d, f) for d, _, fs in os.walk(moddir) for f in fs if f.endswith(".s"))
    pieces, labels, pending = {}, {}, []
    for path in files:
        thumb = False
        for ln, line in enumerate(open(path), 1):
            line = line.rstrip("\n")
            s = line.strip()
            if s == ".thumb":
                thumb = True
            elif s == ".arm":
                thumb = False
            m = LABEL.match(line)
            if m:
                pending.append(m.group(1))
                continue
            m = INSN.match(line)
            if not m:
                continue
            mn, op, addr, raw = m.groups()
            a = int(addr, 16)
            for name in pending:
                labels[name] = a
            pending = []
            if mn == ".word":
                pieces[a] = struct.pack("<I", int(op, 16))
            elif mn == ".hword":
                pieces[a] = struct.pack("<H", int(op, 16))
            elif mn == ".byte":
                pieces[a] = bytes([int(op, 16)])
            elif raw:
                pieces[a] = bytes.fromhex(raw)
            else:
                pieces[a] = ("asm", mn, op or "", thumb, "%s:%d" % (path, ln))
    return pieces, labels


def assemble(piece, addr, labels):
    _, mn, op, thumb, where = piece
    op = IDENT.sub(lambda t: "0x%x" % labels[t.group(0)] if t.group(0) in labels else t.group(0), op)
    k = ks.Ks(ks.KS_ARCH_ARM, ks.KS_MODE_THUMB if thumb else ks.KS_MODE_ARM)
    try:
        out, _ = k.asm("%s %s" % (mn, op), addr)
    except ks.KsError as e:
        sys.exit("%s: cannot assemble '%s %s': %s" % (where, mn, op, e))
    return bytes(out)


def build_module(moddir):
    pieces, labels = parse_module(moddir)
    out, pos = bytearray(), min(pieces)
    base = pos
    for a in sorted(pieces):
        if a != pos:
            sys.exit("%s: gap or overlap at 0x%08X (expected 0x%08X)" % (moddir, a, pos))
        p = pieces[a]
        if isinstance(p, tuple):
            p = assemble(p, a, labels)
            nxt = [x for x in sorted(pieces) if x > a]
            size = (nxt[0] - a) if nxt else len(p)
            if len(p) != size:
                sys.exit("%s: edited instruction at 0x%08X is %d bytes, original slot is %d"
                         % (moddir, a, len(p), size))
        out += p
        pos += len(p)
    return base, bytes(out)


def main(rom_path, out_path, asm_dir="asm"):
    rom = Rom(rom_path)
    changed = []
    for name in sorted(os.listdir(asm_dir)):
        moddir = os.path.join(asm_dir, name)
        if not os.path.isdir(moddir):
            continue
        base, data = build_module(moddir)
        if name == "arm9":
            blob = rom.arm9
        elif name.startswith("overlay9_"):
            oid = int(name.split("_")[1])
            blob = rom.overlay(next(i for i, o in enumerate(rom.ovl) if o["id"] == oid))
        else:
            continue  # arm7 is not rebuilt from asm yet
        if blob.base != base or len(blob.data) != len(data):
            sys.exit("%s: size/base mismatch with the ROM (0x%X/%d vs 0x%X/%d)"
                     % (name, base, len(data), blob.base, len(blob.data)))
        if bytes(blob.data) != data:
            blob.write(base, data)
            changed.append(name)
    import hooks
    if hooks.apply(rom):
        changed.append("src/*.s hooks")
    if data_text.apply(rom):
        changed.append("data/encounters.txt")
    # scripts first: gifts/item_gifts/battles patch operands inside the same script files
    if script_asm.apply(rom):
        changed.append("data/scripts")
    if gifts.apply(rom):
        changed.append("data/gifts.txt")
    if item_gifts.apply(rom):
        changed.append("data/item_gifts.txt")
    if battles.apply(rom):
        changed.append("data/battles.txt")
    if enemy_data.apply(rom):
        changed.append("data/enemies.txt")
    if item_data.apply(rom):
        changed.append("data/items.txt")
    if skill_data.apply(rom):
        changed.append("data/skills.txt")
    if item_effect_data.apply(rom):
        changed.append("data/item_effects.txt")
    if shop_data.apply(rom):
        changed.append("data/shops.txt")
    if quest_data.apply(rom):
        changed.append("data/quests.txt")
    if evolution_data.apply(rom):
        changed.append("data/evolution.txt")
    if evolution_req_data.apply(rom):
        changed.append("data/evolution_requirements.txt")
    if species_data.apply(rom):
        changed.append("data/species.txt")
    rom.finish(out_path)
    print("built %s (modules changed: %s)" % (out_path, ", ".join(changed) or "none"))


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    main(*sys.argv[1:4])
