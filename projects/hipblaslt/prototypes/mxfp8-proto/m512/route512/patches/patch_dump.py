#!/usr/bin/env python3
"""route512 diagnostic: dump the generic prologue's register state at PRELOOP start into D, then end.

usage: patch_dump.py SRC.s DST.s [VGPR ...]   (default VGPRs 7 90 12 15)
D layout (bytes): wave g = (WG1*18 + WG0)*4 + wave; SGPR s0..s99 of wave g at g*400; VGPR list at
327680 + g*1024 + i*256 + lane*4 (up to 4 VGPRs). Output is not a GEMM result.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
V = [int(x) for x in sys.argv[3:]] or [7, 90, 12, 15]
assert len(V) <= 4
L = open(src).read().split('\n')
i = L.index('/* PRELOOP start */')
c = ['/* route512 DIAG register dump */', 's_waitcnt vmcnt(0) lgkmcnt(0)',
     'v_writelane_b32 v183, s96, 0', 'v_writelane_b32 v183, s97, 1', 'v_writelane_b32 v183, s98, 2', 'v_writelane_b32 v183, s99, 3',
     's_mov_b64 s[96:97], s[sgprAddressD:sgprAddressD+1]', 's_mov_b32 s98, 0x200000', 's_mov_b32 s99, Srd127_96',
     's_mul_i32 s95, s[sgprWorkGroup1], 18', 's_add_u32 s95, s95, s[sgprWorkGroup0]', 's_lshl_b32 s95, s95, 2',
     'v_lshrrev_b32 v186, 6, v[vgprSerial]', 'v_add_u32 v186, s95, v186          // g',
     'v_mov_b32 v185, v186', 'v_mul_u32_u24 v186, 400, v186',
     'v_mul_u32_u24 v185, 1024, v185', 'v_and_b32 v187, 63, v[vgprSerial]', 'v_lshlrev_b32 v187, 2, v187',
     'v_add_u32 v185, v185, v187', 'v_add_u32 v185, 327680, v185']
for k, r in enumerate(V):  # v185-v187 are clobbered by the address setup: dumped from copies in v160-v162
    if r in (185, 186, 187):
        c.insert(2, f'v_mov_b32 v{160 + r - 185}, v{r}'); V[k] = 160 + r - 185
    assert V[k] not in (183, 185, 186, 187), r
c += [f'buffer_store_dword v{r}, v185, s[96:99], 0 offen offset:{256 * k}' for k, r in enumerate(V)]
c += ['v_and_b32 v187, 63, v[vgprSerial]', 'v_lshlrev_b32 v187, 2, v187', 'v_add_u32 v187, v186, v187',
      's_mov_b64 exec, 15', 'buffer_store_dword v183, v187, s[96:99], 0 offen offset:384   // s96..s99', 's_mov_b64 exec, 1']
for k in range(95):
    c += [f'v_mov_b32 v187, s{k}', f'buffer_store_dword v187, v186, s[96:99], 0 offen offset:{4 * k}']
c += ['s_waitcnt vmcnt(0)', 's_endpgm']
open(dst, 'w').write('\n'.join(L[:i] + c + L[i:]))
print(dst, 'dump', V)
