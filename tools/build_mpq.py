#!/usr/bin/env python3
"""Build an uncompressed MPQ v1 archive from a directory (WoW 3.3.5a client patch).

Usage: build_mpq.py <source_dir> <out.MPQ>

Every file under source_dir is stored with its relative path (backslashes) as the
archive name, uncompressed, plus a (listfile). Locale 0 (neutral), sector size 4096.
"""
import os
import struct
import sys


def _crypt_table():
    table = [0] * 0x500
    seed = 0x00100001
    for i in range(0x100):
        idx = i
        for _ in range(5):
            seed = (seed * 125 + 3) % 0x2AAAAB
            t1 = (seed & 0xFFFF) << 16
            seed = (seed * 125 + 3) % 0x2AAAAB
            t2 = seed & 0xFFFF
            table[idx] = t1 | t2
            idx += 0x100
    return table


CRYPT = _crypt_table()


def mpq_hash(name, kind):
    seed1, seed2 = 0x7FED7FED, 0xEEEEEEEE
    for ch in name.upper().replace('/', '\\'):
        c = ord(ch)
        seed1 = (CRYPT[(kind << 8) + c] ^ (seed1 + seed2)) & 0xFFFFFFFF
        seed2 = (c + seed1 + seed2 + (seed2 << 5) + 3) & 0xFFFFFFFF
    return seed1


def encrypt(data, key):
    seed = 0xEEEEEEEE
    out = bytearray()
    for (v,) in struct.iter_unpack('<I', data):
        seed = (seed + CRYPT[0x400 + (key & 0xFF)]) & 0xFFFFFFFF
        enc = (v ^ (key + seed)) & 0xFFFFFFFF
        key = ((((~key) << 0x15) + 0x11111111) | (key >> 0x0B)) & 0xFFFFFFFF
        seed = (v + seed + (seed << 5) + 3) & 0xFFFFFFFF
        out += struct.pack('<I', enc)
    return bytes(out)


def build(src, out):
    files = []
    for root, _, names in os.walk(src):
        for n in sorted(names):
            full = os.path.join(root, n)
            files.append((os.path.relpath(full, src).replace('/', '\\'), full))
    files.sort()
    listfile = ('\r\n'.join(name for name, _ in files) + '\r\n').encode()
    entries = [(name, open(full, 'rb').read()) for name, full in files] + [('(listfile)', listfile)]

    ht_size = 1
    while ht_size < len(entries) * 2:
        ht_size <<= 1

    header_size = 32
    blob = bytearray()
    blocks = []
    for name, data in entries:
        blocks.append((header_size + len(blob), len(data), len(data), 0x80000000))  # MPQ_FILE_EXISTS
        blob += data

    hash_table = [(0xFFFFFFFF, 0xFFFFFFFF, 0xFFFF, 0xFFFF, 0xFFFFFFFF)] * ht_size
    for bi, (name, _) in enumerate(entries):
        i = mpq_hash(name, 0) % ht_size
        while hash_table[i][4] != 0xFFFFFFFF:
            i = (i + 1) % ht_size
        hash_table[i] = (mpq_hash(name, 1), mpq_hash(name, 2), 0, 0, bi)

    ht_raw = b''.join(struct.pack('<IIHHI', *e) for e in hash_table)
    bt_raw = b''.join(struct.pack('<IIII', *b) for b in blocks)
    ht_pos = header_size + len(blob)
    bt_pos = ht_pos + len(ht_raw)
    archive_size = bt_pos + len(bt_raw)
    header = struct.pack('<4sIIHHIIII', b'MPQ\x1a', header_size, archive_size, 0, 3,
                         ht_pos, bt_pos, ht_size, len(blocks))
    with open(out, 'wb') as f:
        f.write(header)
        f.write(blob)
        f.write(encrypt(ht_raw, mpq_hash('(hash table)', 3)))
        f.write(encrypt(bt_raw, mpq_hash('(block table)', 3)))
    return len(files), archive_size


if __name__ == '__main__':
    n, size = build(sys.argv[1], sys.argv[2])
    print(f"{sys.argv[2]}: {n} files + (listfile), {size} bytes")
