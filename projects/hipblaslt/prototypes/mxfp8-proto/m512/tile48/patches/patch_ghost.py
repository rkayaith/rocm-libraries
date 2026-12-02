#!/usr/bin/env python3
"""tile48: drop the ghost B rows (48-63) from global traffic.

usage: patch_ghost.py SRC.s DST.s      SRC: kernels/t48-fix.s (patch_t48fix.py output)
The two B loads with soffset s75 cover tile rows 32-63; waves 2 and 3 of those loads fetch rows
48-63 (the next tile's rows) into the unused ghost LDS slot. Those waves now use v90 = v7 + 2^31,
so their lanes are out of range of the B SRD: no memory traffic, zeros written to the ghost slot.
Waves 0 and 1 keep v90 = v7. B traffic per WG drops from 64 to 48 rows (FlyDSL's 48).
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
t = open(src).read()
anchor = 'v_add_u32 v7, v26, v25                             // B: GR row_offset\n'
assert t.count(anchor) == 1
t = t.replace(anchor, anchor +
              'v_lshrrev_b32 v90, 7, v[vgprSerial]                // tile48 ghost: waves 2,3 -> 1\n'
              'v_lshlrev_b32 v90, 31, v90                         // tile48 ghost: 2^31 (out of range)\n'
              'v_add_u32 v90, v7, v90                             // tile48 ghost: B offset for the s75 loads\n')
n = 0
for k in ('0', '128'):
    a = f'buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s75 offen offset:{k} lds'
    n += t.count(a)
    t = t.replace(a, f'buffer_load_dwordx4 v90, s[sgprSrdB:sgprSrdB+3], s75 offen offset:{k} lds')
assert n == 10, n
assert 'v90' not in open(src).read()
open(dst, 'w').write(t)
