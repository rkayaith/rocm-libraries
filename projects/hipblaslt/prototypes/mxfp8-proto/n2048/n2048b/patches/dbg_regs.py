#!/usr/bin/env python3
"""Diagnostic: dump registers at the first MFMA after MARKER into D and end the kernel.

usage: dbg_regs.py SRC.s DST.s MARKER REG... (REG: v20, v148, a48 ...; up to 18)
D layout: wave g = (WG1*9 + WG0)*4 + wave, register r of lane l at g*4608 + 256*r + 4*l. Output is not a GEMM result.
"""
import sys
src, dst, marker = sys.argv[1:4]
R = sys.argv[4:]
assert len(R) <= 16
L = open(src).read().split('\n')
at = marker.startswith('@'); marker = marker.lstrip('@')
i = next(k for k, l in enumerate(L) if marker in l)
i = i + 1 if at else next(k for k in range(i, len(L)) if L[k].startswith('v_mfma'))
c = ['/* DBG register dump */', 's_waitcnt vmcnt(0) lgkmcnt(0)',
     's_mov_b64 s[96:97], s[sgprAddressD:sgprAddressD+1]', 's_mov_b32 s98, 4718592', 's_mov_b32 s99, Srd127_96',
     's_mul_i32 s95, s[sgprWorkGroup1], 9', 's_add_u32 s95, s95, s[sgprWorkGroup0]', 's_lshl_b32 s95, s95, 2',
     'v_lshrrev_b32 v254, 6, v0', 'v_add_u32 v254, s95, v254', 'v_mul_u32_u24 v254, 4608, v254',
     'v_and_b32 v255, 63, v0', 'v_lshl_add_u32 v254, v255, 2, v254']
if R and R[0].startswith('RANGE'):   # RANGE<start>:<bytes>: dump LDS [start, start+bytes) (wave 0 of each WG only), 256 B per row
    a0, n = (int(x, 0) for x in R[0][5:].split(':'))
    c += ['v_lshrrev_b32 v253, 6, v0', 'v_cmp_eq_u32 vcc, 0, v253', 's_and_saveexec_b64 s[94:95], vcc',
          's_mul_i32 s93, s[sgprWorkGroup1], 9', 's_add_u32 s93, s93, s[sgprWorkGroup0]', f's_mul_i32 s93, s93, {n}',
          'v_and_b32 v252, 63, v0', 'v_lshlrev_b32 v252, 2, v252', 'v_add_u32 v254, s93, v252']
    for k in range(n // 256):
        c += [f'v_add_u32 v253, {a0 + 256 * k}, v252', 'ds_read_b32 v255, v253', 's_waitcnt lgkmcnt(0)',
              f'buffer_store_dword v255, v254, s[96:99], 0 offen offset:0', 's_waitcnt vmcnt(0)', 'v_add_u32 v254, 256, v254']
    R = []
for k, r in enumerate(R):
    if r.startswith('L'):   # L<addr>: LDS dword at addr + 4*lane
        c += ['v_and_b32 v253, 63, v0', 'v_lshlrev_b32 v253, 2, v253', f'v_add_u32 v253, {int(r[1:], 0)}, v253',
              'ds_read_b32 v255, v253', 's_waitcnt lgkmcnt(0)', f'buffer_store_dword v255, v254, s[96:99], 0 offen offset:{256 * k}', 's_waitcnt vmcnt(0)']
    elif r.startswith('s'):
        c += [f'v_mov_b32 v255, {r}', f'buffer_store_dword v255, v254, s[96:99], 0 offen offset:{256 * k}', 's_waitcnt vmcnt(0)']
    elif r.startswith('a'):
        c += [f'v_accvgpr_read_b32 v255, {r}', 's_nop 1', f'buffer_store_dword v255, v254, s[96:99], 0 offen offset:{256 * k}', 's_waitcnt vmcnt(0)']
    else:
        c += [f'buffer_store_dword {r}, v254, s[96:99], 0 offen offset:{256 * k}']
c += ['s_waitcnt vmcnt(0)', 's_endpgm']
open(dst, 'w').write('\n'.join(L[:i] + c + L[i:]))
print(dst, 'dump at line', i, R)
