#!/usr/bin/env python3
"""route512 loop SALU trim on the tile48 DTV + 3-stage-ring kernel.

usage: patch_salu.py SRC.s DST.s

After PRELOOP start:
 - A is loaded straight to registers (DTV), so the generated A GR bookkeeping is dead: `s_add_u32/s_addc_u32
   s[sgprSrdA...]`, `s_xor_b32 s[sgprLocalWriteBaseAddrA]` and every `s_add_u32 m0, s[sgprLocalWriteBaseAddrA], X`
   (m0 is always rewritten before the next LDS-DMA) are removed.
 - The B, MXSA and MXSB rings use three counters (s92, s93, s94) that advance together, once per issued K tile,
   always in the order B, MXSA, MXSB, and each computes the same stage delta into s88. The MXSA and MXSB
   counter updates are removed and their LW-base update reuses s88 from the preceding B update (s88 is not
   written in between; checked). 7 + 10 SALU fewer per main-loop K tile.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
i0 = L.index('/* PRELOOP start */'); iend = next(i for i, l in enumerate(L) if l.startswith('label_GW_End') or l.startswith('/* ===== lean'))
out = L[:i0]; n = {'deadA': 0, 'ctr': 0}; state = None
ctr = lambda r: [f's_add_u32 s{r}, s{r}, 1', f's_cmp_eq_u32 s{r}, 3', 's_mov_b32 s88, 40960', 's_cselect_b32 s88, -81920, s88', f's_cselect_b32 s{r}, 0, s{r}']
i = i0
while i < len(L):
    l = L[i]; code = l.split('//')[0].strip()
    if i < iend and (code.startswith(('s_add_u32 s[sgprSrdA], s[sgprSrdA]', 's_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1]',
                                       's_xor_b32 s[sgprLocalWriteBaseAddrA]', 's_add_u32 m0, s[sgprLocalWriteBaseAddrA]'))):
        n['deadA'] += 1; i += 1; continue
    blk = [x.split('//')[0].strip() for x in L[i:i + 5]]
    if i < iend and blk == ctr(92):
        assert state is None, (i, state)
        state = 'B'; out += L[i:i + 5]; i += 5; continue
    elif i < iend and blk in (ctr(93), ctr(94)):
        r = 93 if blk == ctr(93) else 94
        assert state == ('B' if r == 93 else 'A'), (i, state, r)
        assert L[i + 5].startswith('s_add_u32 s[sgprLocalWriteBaseAddrMXS') and L[i + 5].split('//')[0].strip().endswith('s88'), L[i + 5]
        state = 'A' if r == 93 else None
        out.append(f'// route512: MXS{"A" if r == 93 else "B"} ring counter merged with B (s88 reused)'); n['ctr'] += 1; i += 5; continue
    if state and i < iend and re.search(r'\bs88\b', code) and not code.startswith('s_add_u32 s[sgprLocalWriteBaseAddr'):
        raise SystemExit(f's88 written between ring updates at {i}: {l}')
    out.append(l); i += 1
assert state is None, state
open(dst, 'w').write('\n'.join(out))
print(dst, n)
