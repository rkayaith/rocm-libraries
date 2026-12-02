#!/usr/bin/env python3
"""tile48: XCD-local tile mapping as a host parameter (same code).

usage: xcc_cap.py SRC_CAPDIR DST_CAPDIR WGM WGMXCC
Copies an asmlab capture and rewrites kernarg word 8 (WGM | WGMXCC << 16 | CU count << 22; the
captured t48 launch has 0x40010006 = WGM 6, WGMXCC 1, CU count 256) to WGM | WGMXCC << 16.
Same encoding as close512's f44wAxB captures.
"""
import glob, shutil, struct, sys
src, dst, wgm, xcc = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
shutil.copytree(src, dst)
k = glob.glob(dst + '/caps/*/kernarg.bin')
assert len(k) == 1, k
t = bytearray(open(k[0], 'rb').read())
assert struct.unpack_from('<I', t, 8)[0] == 0x40010006, hex(struct.unpack_from('<I', t, 8)[0])
struct.pack_into('<I', t, 8, wgm | xcc << 16)
open(k[0], 'wb').write(t)
print(dst, hex(wgm | xcc << 16))
