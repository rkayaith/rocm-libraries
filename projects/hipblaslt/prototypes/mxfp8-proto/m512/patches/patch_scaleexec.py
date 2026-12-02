#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compact MX-scale global reads via EXEC masking (asm prototype).

usage: patch_scaleexec.py SRC.s DST.s
Like patch_scalefetch.py, but the surplus lanes are switched off with EXEC around every
MXSA/MXSB DTL load (masks in s[92:93] / s[96:97], saved EXEC in s[98:99]), so they cost no
address/data-path cycles. Waves with an empty mask still issue the instruction (vmcnt
accounting unchanged).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
t = '\n'.join(L)
mt = {'MXSA': int(re.search(r'^\.set MT0, (\d+)', t, re.M).group(1)),
      'MXSB': int(re.search(r'^\.set MT1, (\d+)', t, re.M).group(1))}
mask = {'MXSA': 's[92:93]', 'MXSB': 's[96:97]'}
READS_SCC = ('s_addc_u32', 's_subb_u32', 's_cbranch_scc', 's_cselect', 's_cmov')
WRITES_SCC = ('s_add_u32', 's_sub_u32', 's_addc_u32', 's_cmp', 's_and_', 's_or_', 's_xor_', 's_lshl', 's_lshr',
              's_cselect', 's_bfe', 's_mul_hi', 's_max', 's_min', 's_add_i32', 's_sub_i32')
out, n = [], 0
for i, l in enumerate(L):
    s = l.split('//')[0].strip()
    m = re.match(r'buffer_load_dwordx4 v\d+, s\[sgprSrd(MXS[AB]):', s)
    if m and s.endswith('lds'):
        # SCC must not be live across the inserted s_and_saveexec
        for nxt in L[i + 1:i + 60]:
            ns = nxt.split('//')[0].strip()
            if ns.startswith(READS_SCC):
                raise SystemExit(f'SCC live across scale load at line {i + 1}: {ns}')
            if ns.startswith(WRITES_SCC):
                break
        out += [f's_and_saveexec_b64 s[98:99], {mask[m.group(1)]}   // scaleexec', l, 's_mov_b64 exec, s[98:99]']
        n += 1
        continue
    out.append(l)
    if re.match(r'v_add_u32 v\d+, v\d+, v\d+\s+// Final offset calc', l.strip()):
        k = 'MXSA' if not any('scaleexec mask MXSA' in o for o in out) else 'MXSB'
        out.append(f'v_cmp_gt_u32 {mask[k]}, {16 * (mt[k] // 32)}, v[vgprSerial]   // scaleexec mask {k}')
open(dst, 'w').write('\n'.join(out))
print(dst, 'MT', mt, 'wrapped loads', n)
