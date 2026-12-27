#!/usr/bin/env python3
"""Decoders/encoders for the game's data tables.

Everything takes and returns plain bytes/lists so it works both on `extracted/`
files and on the in-memory files of a `rompatch.Rom` (see tools/rompatch.py).

Tables
------
species   data/BPDATA.BIN   253 records x 29 u32 (one per Digimon)
stage     data/STAGE_DATA.PAK entries: 4-word header + N 7-word records
mapinfo   data/MAP_INFO.PAK entries: "IPAM" header + 16-byte-aligned records (raw)
messages  data/MSG/MESPAK0N.PAK page/pointer tables (see docs/text_system.md)

Field meanings marked (?) are inferred from the data, not confirmed in code.

Usage:
    tables.py species [extracted_dir]      TSV of the species table
    tables.py stage   [extracted_dir]      TSV of every stage record
    tables.py selftest [extracted_dir]     decode->encode round-trips every table
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pak as pakmod  # noqa: E402

NONE = 0xFFFFFFFF

# --- species (BPDATA.BIN) --------------------------------------------------
SPECIES_WORDS = 29
SPECIES_COUNT = 253
SPECIES_FIELDS = (
    "flags",       # 3 = plain, 31 = has three extra attack slots (?)
    "id",          # == record index
    "name_msg",    # MESPAK00 string index of the name
    "ref3",        # (?) rises with id, 0xFFFFFFFF for the late (Mega/special) entries
    "family",      # (?) 0..3 small enum, rises with evolution level
    "f5", "f6", "f7", "f8", "f9", "f10", "f11", "f12",
    "slot0_id", "slot0_a", "slot0_b", "slot0_c",   # three 4-word sub-records (?)
    "slot1_id", "slot1_a", "slot1_b", "slot1_c",
    "slot2_id", "slot2_a", "slot2_b", "slot2_c",
    "f25", "f26", "f27", "f28",
)


def decode_species(data):
    n = len(data) // (4 * SPECIES_WORDS)
    out = []
    for i in range(n):
        w = struct.unpack_from("<%dI" % SPECIES_WORDS, data, i * 4 * SPECIES_WORDS)
        out.append(dict(zip(SPECIES_FIELDS, w)))
    return out


def encode_species(recs):
    return b"".join(struct.pack("<%dI" % SPECIES_WORDS, *[r[k] for k in SPECIES_FIELDS]) for r in recs)


# --- stage data (STAGE_DATA.PAK entries) -----------------------------------
STAGE_REC_WORDS = 7


def decode_stage(entry):
    """Header is 4 words (h0, h1, count, 16) followed by `count` 7-word records.
    Not every entry follows this shape (entries 0 and 1 are large and different);
    those decode with kind='raw'."""
    w = struct.unpack("<%dI" % (len(entry) // 4), entry)
    if len(w) >= 4 and w[3] == 16 and len(w) == 4 + w[2] * STAGE_REC_WORDS:
        recs = [w[4 + i * STAGE_REC_WORDS:4 + (i + 1) * STAGE_REC_WORDS] for i in range(w[2])]
        return {"kind": "records", "header": w[:2], "records": recs}
    return {"kind": "raw", "words": w}


def encode_stage(d):
    if d["kind"] == "raw":
        return struct.pack("<%dI" % len(d["words"]), *d["words"])
    recs = d["records"]
    flat = [x for r in recs for x in r]
    return struct.pack("<%dI" % (4 + len(flat)), d["header"][0], d["header"][1], len(recs), 16, *flat)


# --- map info (MAP_INFO.PAK entries) ---------------------------------------
def decode_mapinfo(entry):
    magic, ver, kind, _, w, h = struct.unpack_from("<4sIBBHHH", entry, 0)[:6]
    if magic != b"IPAM":
        raise ValueError("not a MAPI entry")
    return {"version": ver, "width": w, "height": h, "body": entry[16:]}


# --- messages ---------------------------------------------------------------
def decode_msg_page(page):
    """One page: u32 0, u32 count, count x u32 offsets (from page start)."""
    n = struct.unpack_from("<I", page, 4)[0]
    offs = struct.unpack_from("<%dI" % n, page, 8)
    out = []
    for o in offs:
        e = page.index(0, o)
        out.append(page[o:e].decode("cp932"))
    return out


def encode_text(s):
    return s.encode("cp932")


def encode_msg_page(strings):
    n = len(strings)
    head = 8 + 4 * n
    body = bytearray()
    offs = []
    for s in strings:
        offs.append(head + len(body))
        b = encode_text(s) + b"\0"
        body += b + b"\0" * (-len(b) % 4)
    return struct.pack("<II%dI" % n, 0, n, *offs) + bytes(body)


# --- CLI ----------------------------------------------------------------------
def _ex(argv, i):
    return argv[i] if len(argv) > i else os.path.join(os.path.dirname(os.path.dirname(
        os.path.abspath(__file__))), "extracted")


def _names(ex):
    d = open(os.path.join(ex, "data/MSG/MESPAK00.PAK"), "rb").read()
    return decode_msg_page(pakmod.read_entry(d, pakmod.entries(d)[0]))


def main(argv):
    if len(argv) < 2:
        sys.exit(__doc__)
    cmd, ex = argv[1], _ex(argv, 2)
    if cmd == "species":
        names = _names(ex)
        recs = decode_species(open(os.path.join(ex, "data/BPDATA.BIN"), "rb").read())
        print("\t".join(("name",) + SPECIES_FIELDS))
        for r in recs:
            print("\t".join([names[r["name_msg"]]] + [str(r[k]) for k in SPECIES_FIELDS]))
    elif cmd == "stage":
        d = open(os.path.join(ex, "data/STAGE_DATA.PAK"), "rb").read()
        for i, e in enumerate(pakmod.entries(d)):
            s = decode_stage(pakmod.read_entry(d, e))
            if s["kind"] == "raw":
                print("%d\traw\t%d words" % (i, len(s["words"])))
                continue
            for r in s["records"]:
                print("%d\t%s\t%s" % (i, s["header"], "\t".join(str(int(x)) if x < 0x80000000 else "-1" if x == NONE else hex(x) for x in r)))
    elif cmd == "selftest":
        bp = open(os.path.join(ex, "data/BPDATA.BIN"), "rb").read()
        assert encode_species(decode_species(bp)) == bp
        d = open(os.path.join(ex, "data/STAGE_DATA.PAK"), "rb").read()
        kinds = {"records": 0, "raw": 0}
        for e in pakmod.entries(d):
            b = pakmod.read_entry(d, e)
            s = decode_stage(b)
            assert encode_stage(s) == b
            kinds[s["kind"]] += 1
        for n in range(6):
            p = open(os.path.join(ex, "data/MSG/MESPAK0%d.PAK" % n), "rb").read()
            for e in pakmod.entries(p):
                pg = pakmod.read_entry(p, e)
                assert decode_msg_page(pg) == decode_msg_page(encode_msg_page(decode_msg_page(pg)))
        print("selftest OK: species %d, stage %s" % (len(decode_species(bp)), kinds))
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
