#!/usr/bin/env python3
"""Tile-mapping host parameter on the same code: copy an asmlab capture and rewrite kernarg word at byte 8.

usage: wgm_cap.py SRC_CAPDIR DST_CAPDIR WGM WGMXCC [CHUNK [K]]
Develop MT96x128x128 kernel decodes the word as WGM [9:0], WGMXCC [13:10], chunk [21:14], K-coherent K [31:22]
(captured default 0x2004 = WGM 4, WGMXCC 8). Same idea as tile48's xcc_cap.py (different encoding).
"""
import glob, shutil, struct, sys
src, dst, wgm, xcc = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
chunk = int(sys.argv[5]) if len(sys.argv) > 5 else 0
kk = int(sys.argv[6]) if len(sys.argv) > 6 else 0
shutil.rmtree(dst, ignore_errors=True)
shutil.copytree(src, dst)
k = glob.glob(dst + '/caps/*/kernarg.bin'); assert len(k) == 1, k
t = bytearray(open(k[0], 'rb').read())
old = struct.unpack_from('<I', t, 8)[0]; assert old == 0x2004, hex(old)
new = wgm | xcc << 10 | chunk << 14 | kk << 22
struct.pack_into('<I', t, 8, new); open(k[0], 'wb').write(t)
print(dst, hex(old), '->', hex(new))
