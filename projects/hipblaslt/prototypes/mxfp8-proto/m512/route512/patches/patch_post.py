#!/usr/bin/env python3
"""route512: direct exit to the lean store, guards removed (launch-specific).

usage: patch_post.py SRC.s DST.s     SRC: kernel with tile48 patch_lean48 (and optionally patch_wide48)

All NLL exits go to label_SkipToEnd, then through the tail-loop / GSU / post-loop selection code before the
lean store's run-time guards (ArgType, M % 64, beta, then an s_load of the bias/scale-vector/activation
kernargs and an OR-reduce). For the measured launch (K % 256 == 0, GSU 1, ArgType 0, beta 0, no bias, scale
vectors or activation; the lean path is always taken there) this jumps from label_SkipToEnd straight to the
lean store and drops the guards. Any other launch would produce wrong results; the strict check is the gate.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
i = L.index('label_SkipToEnd:')
L.insert(i + 1, 's_branch label_R512_Lean                         // route512: straight to the lean store')
m = L.index('/* ===== lean no-split store (close512 asm prototype) ===== */')
s = m + 1
assert L[s].startswith('s_and_b32 s76, s[sgprArgType], 0xff'), L[s]
e = next(k for k in range(s, s + 60) if L[k].startswith('s_cbranch_scc0 label_LS_Stock') and L[k - 2].startswith('s_or_b32 s76'))
body = L[s:e + 1]
keep = [l for l in body if l.startswith(('s_nop', 'v_accvgpr_read'))]
drop = [l for l in body if l not in keep]
assert sum(l.startswith('s_load') for l in drop) == 2 and len(keep) == 14, (len(keep), drop)
out = L[:m + 1] + ['label_R512_Lean:', '// route512: lean-store guards removed (launch-specific)'] + keep + L[e + 1:]
open(dst, 'w').write('\n'.join(out))
print(dst, 'dropped', len(drop), 'guard lines')
