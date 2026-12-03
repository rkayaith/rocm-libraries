#!/usr/bin/env python3
"""tsk.py IN.s OUT.s : per-K-tile timeline records for n512c emit512 EPI=1 kernels (diagnostic, wrong output).

Applies tstamp512.py 'ours' (start, first/last MFMA, end, HW_ID, XCC_ID in token row 0 of the tile, 8 dwords per wave), then
samples s_memrealtime into s[98:99] right after every K-loop barrier (pre-loop barrier = lane 0, barrier of iteration t =
lane t + 1) and copies the low dword into lane k of v187 after the next lgkmcnt(0) wait (no extra wait). At the end lanes
0..19 of v187 are stored to token rows 1..3 of the tile, 8 dwords per row, at the wave's 32-byte column slot.
"""
import re, subprocess, sys, os
src, dst = sys.argv[1:3]
tmp = dst + '.ts0.s'
subprocess.run([sys.executable, os.path.join(os.path.dirname(__file__), 'tstamp512.py'), src, tmp, 'ours'], check=True, stdout=subprocess.DEVNULL)
s = open(tmp).read(); os.remove(tmp)
a = s.index('/* PRELOOP start */'); b = s.index('/* n512c lean store: addresses under the last MFMAs */')
loop = s[a:b]
lines = loop.split('\n'); out = []; lane = 0; pending = None
for ln in lines:
    out.append(ln)
    if ln.startswith('s_barrier'):
        out.append('s_memrealtime s[98:99]  // tsk: K-tile start sample')
        pending = lane; lane += 1
    elif pending is not None and ln.startswith('s_waitcnt') and 'lgkmcnt(0)' in ln:
        out.append(f'v_writelane_b32 v187, s98, {pending}  // tsk')
        pending = None
assert pending is None and lane == 20, (lane, pending)
s = s[:a] + '\n'.join(out) + s[b:]
rec = '''s_mov_b64 exec, -1       // tsk (the tstamp record left exec = 1)
v_and_b32 v186, 63, v0   // tsk: lanes 0..19 of v187 -> token rows 1..3
v_lshrrev_b32 v185, 3, v186
v_add_u32 v185, 1, v185
s_lshl_b32 s94, s42, 1
v_mul_lo_u32 v185, v185, s94
v_and_b32 v186, 7, v186
v_lshl_add_u32 v185, v186, 2, v185
v_add_u32 v185, s93, v185
s_mov_b64 exec, 0xfffff
buffer_store_dword v187, v185, s[72:75], 0 offen
s_waitcnt vmcnt(0)
s_endpgm
// tstamp end'''
k = s.index('// tstamp end')
e = s.rindex('s_endpgm', 0, k)
s = s[:e] + rec + s[k + len('// tstamp end'):]
open(dst, 'w').write(s)
print(dst, 'samples', lane)
