#!/usr/bin/env python3
"""Editable shop stock (overlay 0, the shop screen code).

  shop_data.py export [extracted_dir] [out.txt]    -> data/shops.txt
  shop_data.py apply  <rom.nds> <out.nds> [txt]

Overlay 0 (base 0x0223BC00) holds
  * 12 shop records of 5 bytes at 0x0226137E: four s8 stock-list numbers (-1 = none) and a type byte;
    the shop id is the operand of script command shop_open_120;
  * 18 stock lists, pointed to by the table at 0x022613BC; each is s16 item ids ended by -1.

Line format (everything after '#' is a comment):
  list <n> <item id> ...          items stocked by list n (item ids: data/items.txt)
  shop <id> <l0> <l1> <l2> <l3> <type>
A list that holds more items than the original moves to the extra code block (rompatch.py), and so do the two tables
when there are new shops (from 12 on) or new lists (from 18 on).  Which of the four slots a shop screen uses
for buying, selling etc. is not decoded yet.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import checks  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "shops.txt")
BASE = 0x0223BC00
SHOPS, N_SHOPS = 0x0226137E, 12
PTRS, N_LISTS = 0x022613BC, 18
MAX_ITEMS = 132                 # the longest list the game shows elsewhere: every weapon in the bag
# words in the shop code that hold SHOPS + n, and the one that holds PTRS
SHOP_WORDS, PTRS_WORD = {0x0224F8B0: 0, 0x0224F8A8: 1, 0x0224F8B4: 2, 0x0224F8B8: 3, 0x0224F8A0: 4}, 0x0224F8AC
ITEM_TABLE, ARM9_BASE = 0x021559B0, 0x02000000


def read_lists(read32, read16):
    out = []
    for i in range(N_LISTS):
        p, ids = read32(PTRS + 4 * i), []
        while True:
            v = read16(p + 2 * len(ids))
            if v == -1:
                break
            ids.append(v)
        out.append((p, ids))
    return out


def export(ex, out):
    ov = open(os.path.join(ex, "ghidra/overlay9_0000_0223BC00.bin"), "rb").read()
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    names = tables._names(ex)

    def item_name(i):
        name_msg = struct.unpack_from("<H", arm9, ITEM_TABLE + i * 16 + 4 - ARM9_BASE)[0]
        return names[name_msg] if name_msg < len(names) else "?"

    r32 = lambda a: struct.unpack_from("<I", ov, a - BASE)[0]
    r16 = lambda a: struct.unpack_from("<h", ov, a - BASE)[0]
    L = ["# Shop stock (overlay 0).  See tools/shop_data.py.  Edit, then `make build`.",
         "# shop <id> <list0> <list1> <list2> <list3> <type>   (-1 = no list)"]
    for s in range(N_SHOPS):
        v = struct.unpack_from("<4bB", ov, SHOPS + 5 * s - BASE)
        L.append("shop %d %d %d %d %d %d" % ((s,) + v))
    L.append("")
    for n, (p, ids) in enumerate(read_lists(r32, r16)):
        L.append("# list %d at 0x%08X" % (n, p))
        L.append("list %d %s" % (n, " ".join(map(str, ids))))
        L.append("#   " + ", ".join(item_name(i) for i in ids))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d shops, %d lists)" % (out, N_SHOPS, N_LISTS))


def apply(rom, txt=DEFAULT_TXT):
    if not os.path.exists(txt):
        return False
    blob = rom.overlay(0)
    before = bytes(blob.data)
    orig = read_lists(blob.u32, lambda a: struct.unpack("<h", blob.read(a, 2))[0])
    rows = checks.Rows(txt)
    ptrs, shops, long, last = {i: p for i, (p, _) in enumerate(orig)}, {}, {}, {"shop": N_SHOPS - 1, "list": N_LISTS - 1}
    lists_of = []
    for n, w in rows:
        with rows.line(n):
            if w[0] == "shop":
                checks.columns(w[1:], ("shop", "list0", "list1", "list2", "list3", "type"))
                shop = checks.number(w[1], "shop", 0, 255)
                rows.once(n, ("shop", shop), "shop %d" % shop)
                slots = [checks.number(x, "list", 0, 127, none=-1) for x in w[2:6]]
                lists_of.append((n, slots))
                shops[shop] = struct.pack("<4bB", *slots, checks.number(w[6], "type", 0, 255))
            elif w[0] == "list" and len(w) > 1:
                num = checks.number(w[1], "list", 0, 127)
                rows.once(n, ("list", num), "list %d" % num)
                p, old = orig[num] if num < N_LISTS else (0, [])
                ids = [checks.number(x, "item", 0, checks.ITEMS - 1) for x in w[2:]]
                if len(ids) > MAX_ITEMS:
                    raise ValueError("a list holds at most %d items, found %d" % (MAX_ITEMS, len(ids)))
                if len(ids) > len(old) or num >= N_LISTS:
                    if not ids:
                        raise ValueError("list %d is empty" % num)
                    long[num] = struct.pack("<%dh" % (len(ids) + 1), *ids, -1)
                    continue
                blob.write(p, struct.pack("<%dh" % (len(old) + 1), *(ids + [-1] * (len(old) + 1 - len(ids)))))
            else:
                raise ValueError("a line starts with `shop <id>` or `list <n>`")
    for word, have, count in (("shop", shops, N_SHOPS), ("list", {**ptrs, **long}, N_LISTS)):
        new = sorted(i for i in have if i >= count)
        if new != list(range(count, count + len(new))):
            rows.bad.append("%s: new %ss are numbered from %d on without gaps, found %s" % (
                rows.path, word, count, ", ".join(map(str, new))))
    for n, slots in lists_of:
        for s in slots:
            if s >= N_LISTS and s not in long:
                rows.error(n, "there is no list %d" % s)
    rows.done()
    ptrs.update((i, rom.add_extra(data)) for i, data in sorted(long.items()))
    if len(ptrs) > N_LISTS:
        blob.set32(PTRS_WORD, rom.add_extra(struct.pack("<%dI" % len(ptrs), *(ptrs[i] for i in sorted(ptrs)))))
    else:
        for i in long:
            blob.set32(PTRS + 4 * i, ptrs[i])
    for i in shops:
        if i < N_SHOPS:
            blob.write(SHOPS + 5 * i, shops[i])
    if max(shops, default=0) >= N_SHOPS:
        table = blob.read(SHOPS, 5 * N_SHOPS) + b"".join(shops[i] for i in sorted(shops) if i >= N_SHOPS)
        at = rom.add_extra(table)
        for word, plus in SHOP_WORDS.items():
            blob.set32(word, at + plus)
    return bytes(blob.data) != before


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
               argv[3] if len(argv) > 3 else DEFAULT_TXT)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_TXT)
        rom.finish(argv[3])
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
