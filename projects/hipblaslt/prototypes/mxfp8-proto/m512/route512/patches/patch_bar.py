#!/usr/bin/env python3
"""route512 H4: drop the two write-after-read barriers per main-loop copy of the tile48 3-stage-ring kernel.

usage: patch_bar.py SRC.s DST.s     SRC: t48-d2r3l-derived kernel (patch_ring48 N=3)

Each MAINLOOP copy (iteration j) has 4 s_barrier: B1 after "ring: iteration j k1 half landed" (RAW, kept),
B2 right after the k1 B ds_reads (WAR), B3 after "ring: iteration j+1 k0 half landed" (RAW, kept) and B4
before the k1 B global->LDS loads (WAR). Every write issued in iteration j targets stage (j+2) % 3 =
(j-1) % 3, whose last reads were issued and lgkmcnt-waited in iteration j-1, before B3(j-1); no wave
passes B1(j) until all waves reached it, so B1(j) already orders those reads before any write of iteration
j. B2 and B4 are removed in all 4 MAINLOOP copies only (NGLL/NLL keep theirs).
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
out, copy, n = [], None, 0
for i, l in enumerate(L):
    if l.startswith('/* MAINLOOP_C') and l.endswith('start */'): copy = l
    if l.startswith('/* MAINLOOP_C') and l.endswith('end */'): copy = None
    if copy and l.startswith('s_barrier'):
        prev = L[i - 1]
        nxt = [x for x in L[i + 1:i + 8] if not x.startswith('s_add_u32 m0')]
        b2 = prev.startswith('ds_read_b128 v[72:75], v10 offset:10240')
        b4 = nxt and nxt[0].startswith('buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds')
        if b2 or b4:
            out.append('// route512: WAR barrier removed (' + ('B2' if b2 else 'B4') + ')'); n += 1; continue
    out.append(l)
assert n == 8, n  # 4 main-loop copies (DTV 4 buffers x C0/C1)
open(dst, 'w').write('\n'.join(out))
print(dst, 'removed', n, 'barriers')
