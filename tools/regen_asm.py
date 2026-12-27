#!/usr/bin/env python3
"""Regenerate the asm/ listings from the original ROM without losing hand edits (`make asm`).

Usage: regen_asm.py <extracted_dir> <asm_dir> [--force]

The listings are written from scratch, so anything changed by hand would disappear.  If the code or data in
asm/ differs from the original ROM this refuses to run unless --force is given.  Whenever regenerating
changes any file (hand-written comments, labels, forced code edits) the old tree is kept in build/asm_backup/.
"""
import filecmp
import os
import shutil
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_asm  # noqa: E402
import disasm  # noqa: E402
import verify_asm  # noqa: E402


def code_edits(ex, asm):
    """Places where asm/ no longer matches the original binaries."""
    out = []
    for name, ref in verify_asm.reference(ex).items():
        moddir = os.path.join(asm, name)
        if not os.path.isdir(moddir):
            continue
        try:
            base, data = build_asm.build_module(moddir)
        except (SystemExit, ValueError) as e:  # an edit that does not assemble is still an edit
            out.append("%s: %s" % (moddir, e))
            continue
        if len(data) != len(ref):
            out.append("%s: size differs from the original" % moddir)
            continue
        out += [(moddir, a) for a in build_asm.diff_words(ref, data, base)]
    return out


def same_tree(a, b):
    c = filecmp.dircmp(a, b, ignore=[])
    if c.left_only or c.right_only or filecmp.cmpfiles(a, b, c.common_files, shallow=False)[0] != c.common_files:
        return False
    return all(same_tree(os.path.join(a, d), os.path.join(b, d)) for d in c.common_dirs)


def main(argv):
    force = "--force" in argv
    args = [a for a in argv[1:] if a != "--force"]
    if len(args) != 2:
        sys.exit(__doc__)
    ex, asm = args
    if not os.path.isdir(asm):
        return disasm.main(ex, asm)
    edits = code_edits(ex, asm)
    if edits and not force:
        for e in edits[:10]:
            print("  edited: " + (e if isinstance(e, str) else build_asm.find_line(*e)), file=sys.stderr)
        sys.exit("asm/ has %d hand edit(s) that regenerating would erase, so nothing was changed.\n"
                 "To build your ROM use `make build`. To regenerate anyway use FORCE=1 "
                 "(the old files are kept in build/asm_backup/)." % len(edits))
    backup = os.path.join("build", "asm_backup", time.strftime("%Y%m%d-%H%M%S"))
    shutil.copytree(asm, backup)
    disasm.main(ex, asm)
    if same_tree(backup, asm):
        shutil.rmtree(backup)
    else:
        print("asm/ changed; the previous files are in %s" % backup)


if __name__ == "__main__":
    main(sys.argv)
