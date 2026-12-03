#!/usr/bin/env python3
"""scalesched.py IN.s OUT.s: s25600b scale-operand hazard by scheduling. Per K tile the kernel builds the MFMA scale dword
(v_mul, v_mul, v_lshl_or) right after `s_waitcnt vmcnt(..)` + `s_waitcnt lgkmcnt(4)` and issues the first MFMA directly
after it (VALU write -> MFMA read needs 2 wait states). The weight wait does not guard the scale VALUs (their inputs come
from LDS), so it moves below them, together with up to two directly preceding SALU SRD-increment lines (no M0, no
s_waitcnt). Remaining wait states are left to hazscan.py fix."""
import re, sys
L = open(sys.argv[1]).read().split('\n'); n = 0
i = 0
while i < len(L):
    if 'scale dword [a a b b]' in L[i] and L[i].lstrip().startswith('v_lshl_or_b32') and i + 1 < len(L) and L[i + 1].lstrip().startswith('v_mfma'):
        if (L[i - 1].lstrip().startswith('v_mul_u32_u24') and L[i - 2].lstrip().startswith('v_mul_u32_u24')
                and L[i - 3].lstrip().startswith('s_waitcnt lgkmcnt') and L[i - 4].lstrip().startswith('s_waitcnt vmcnt')):
            mv = [L[i - 4]]; top = i - 4
            k = top - 1
            while len(mv) < 3 and k >= 0 and re.match(r'^\s*s_(add|addc)_u32 s\[sgprSrdB(\+1)?\]', L[k]):
                mv.insert(0, L[k]); k -= 1
            start = k + 1
            body = L[top + 1:i + 1]          # lgkmcnt wait, v_mul, v_mul, v_lshl_or
            L[start:i + 1] = body + mv
            n += 1; i = start + len(body) + len(mv)
            continue
    i += 1
open(sys.argv[2], 'w').write('\n'.join(L))
print('SCALESCHED', sys.argv[2], 'blocks', n)
