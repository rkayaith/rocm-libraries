#!/usr/bin/env python3
"""s25600b diagnostic (route512 patch_dump.py adapted): dump the register state at the fast-path entry
(after the generic prologue) into D, then end. Output is not a GEMM result.

usage: dump8.py SRC.s DST.s [VGPR ...]   (default VGPRs 7 8 10 0)
D layout (bytes): wave g = WorkGroup0*4 + wave (WorkGroup0 = tile after the XCC remap, WG1 = 0);
SGPR s0..s99 of wave g at g*400; VGPR list at 327680 + g*1024 + i*256 + lane*4 (up to 4 VGPRs).
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
V = [int(x) for x in sys.argv[3:]] or [7, 8, 10, 0]
assert len(V) <= 4 and not set(V) & {183, 185, 186, 187}
L = open(src).read().split('\n')
i = next(k for k, l in enumerate(L) if l.startswith('/* ===== s25600 DTV fast path'))
i = next((k + 1 for k, l in enumerate(L) if l == 'label_FlyEntry:'), i + 3)   # after the loop-count guard / at the specialized entry
c = ['/* s25600b DIAG register dump */', 's_waitcnt vmcnt(0) lgkmcnt(0)',
     'v_writelane_b32 v183, s96, 0', 'v_writelane_b32 v183, s97, 1', 'v_writelane_b32 v183, s98, 2', 'v_writelane_b32 v183, s99, 3',
     's_mov_b64 s[96:97], s[sgprAddressD:sgprAddressD+1]', 's_mov_b32 s98, 0x200000', 's_mov_b32 s99, Srd127_96',
     's_lshl_b32 s95, s[sgprWorkGroup0], 2',
     'v_lshrrev_b32 v186, 6, v[vgprSerial]', 'v_add_u32 v186, s95, v186          // g',
     'v_mov_b32 v185, v186', 'v_mul_u32_u24 v186, 400, v186',
     'v_mul_u32_u24 v185, 1024, v185', 'v_and_b32 v187, 63, v[vgprSerial]', 'v_lshlrev_b32 v187, 2, v187',
     'v_add_u32 v185, v185, v187', 'v_add_u32 v185, 327680, v185']
c += [f'buffer_store_dword v{r}, v185, s[96:99], 0 offen offset:{256 * k}' for k, r in enumerate(V)]
c += ['v_and_b32 v187, 63, v[vgprSerial]', 'v_lshlrev_b32 v187, 2, v187', 'v_add_u32 v187, v186, v187',
      's_mov_b64 exec, 15', 'buffer_store_dword v183, v187, s[96:99], 0 offen offset:384   // s96..s99', 's_mov_b64 exec, 1']
for k in range(96):
    c += [f'v_mov_b32 v187, s{k}', f'buffer_store_dword v187, v186, s[96:99], 0 offen offset:{4 * k}']
c += ['s_mov_b64 exec, -1', 's_waitcnt vmcnt(0)', 's_endpgm']
open(dst, 'w').write('\n'.join(L[:i] + c + L[i:]))
print(dst, 'dump', V)
