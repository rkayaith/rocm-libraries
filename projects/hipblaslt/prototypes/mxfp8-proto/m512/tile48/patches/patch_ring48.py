#!/usr/bin/env python3
"""tile48: close512 patch_ring44.py applied unchanged to t48 kernels (same B LDS layout as f44 after patch_t48fix.py).

N-stage LDS ring for B (activations) and the MX scales of f44 DTV kernels (close512 asm prototype).

usage: patch_ring44.py SRC.s DST.s [N]     SRC: output of patch_dtv44d.py (start-of-iteration DTV)
The generated f44 schedule double-buffers B+scales (XOR swap, stage stride 40960 B): iteration
j+2 is loaded during iteration j into the stage being consumed (h0 after the k0 reads, h1 after
the k1 reads). Here the GR bases and LR offsets advance by one 40960-B stage with wrap after N
stages, so iteration j loads j+N (same freed-stage rule), the preloop fills iterations 2..N-1
(full steady-state groups: 4 dummy dword loads in the DTV slot + B/scale loads), and the
generated waits become exact for N: k1-read wait vmcnt(10(N-1)), next-k0 wait vmcnt(9+10(N-2)).
With deeper B waits the in-order vmcnt no longer forces the DTV loads early.
LDS = N * 40960 (N <= 4). Temps s88 (GR wrap), s89/s90 (LR stage step / counter).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
N = int(sys.argv[3]) if len(sys.argv) > 3 else 4
NOBAR = 'nobar' in sys.argv[4:]   # prefetch distance N-1 into the stage freed one iteration earlier; WAR barriers dropped
D = N - 1 if NOBAR else N
S = 40960 if N <= 4 else 24576   # compact stride: the B (0x4000) + scale (0x8000, 0x9000) window is 24 KB
assert 2 <= N <= 6
CNT = {'sgprLocalWriteBaseAddrB': 92, 'sgprLocalWriteBaseAddrMXSA': 93, 'sgprLocalWriteBaseAddrMXSB': 94}
L = open(src).read().split('\n')
iLoop = L.index('label_LoopBeginL:'); iEnd = L.index('label_SkipToEnd:')
iPre = L.index('/* PRELOOP start */')

def gr_adv(reg):  # per-base stage counter (base offsets may exceed the stage stride)
    c = CNT[reg]
    return [f's_add_u32 s{c}, s{c}, 1', f's_cmp_eq_u32 s{c}, {N}', f's_mov_b32 s88, {S}',
            f's_cselect_b32 s88, {-(N - 1) * S}, s88', f's_cselect_b32 s{c}, 0, s{c}',
            f's_add_u32 s[{reg}], s[{reg}], s88            // ring: next stage (wrap after {N})']
lr_step = ['s_add_u32 s90, s90, 1                     // ring LR stage++', f's_cmp_eq_u32 s90, {N}',
           f's_mov_b32 s89, {S}', f's_cselect_b32 s89, {-(N - 1) * S}, s89', 's_cselect_b32 s90, 0, s90']
out = []; n = {'gr': 0, 'lr': 0, 'w1': 0, 'w2': 0}
i = 0; copy = None
grp2 = None
# locate preloop group 2 (iteration 1 loads): after 's_cbranch_scc1 label_SkipToNLL' up to 's_cmp_le_u32 s[sgprLoopCounterL], 2'
a = next(k for k in range(iPre, iLoop) if L[k].startswith('s_cbranch_scc1 label_SkipToNLL'))
b = next(k for k in range(a, iLoop) if L[k].startswith('s_cmp_le_u32 s[sgprLoopCounterL], 2'))
grp2 = [l for l in L[a + 1:b]]
c = next(k for k in range(b, iLoop) if L[k].startswith('s_cbranch_scc1 label_SkipToNGLL'))
for k, l in enumerate(L):
    m = re.match(r'^s_xor_b32 s\[(sgprLocalWriteBaseAddr(B|MXSA|MXSB))\], s\[\1\], s\[sgprSwap\2\]', l)
    if m and iPre <= k < iEnd:
        out += gr_adv(m.group(1)); n['gr'] += 1; continue
    m = re.match(r'^v_xor_b32 v(\d+), v\1, v(\d+)', l)
    if m and iPre <= k < iEnd and int(m.group(1)) in (3, 5, 8, 10, 13, 16):
        v = int(m.group(1))
        if v == 3: out += lr_step; n['lr'] += 1
        out.append(f'v_add_u32 v{v}, s89, v{v}   // ring LR rotate'); continue
    if iLoop <= k < iEnd:
        mc = re.match(r'^/\* ((MAINLOOP|NGLL|NLL)_C[01]) start \*/', l)
        if mc: copy = mc.group(1); nbar = 0
        if NOBAR and copy and copy.startswith('MAINLOOP') and l.startswith('s_barrier'):
            nbar += 1
            if nbar in (2, 4):
                out.append('// ring nobar: removed write-after-read barrier'); n['bar'] = n.get('bar', 0) + 1; continue
        if copy and copy.startswith('MAINLOOP'):
            if l.startswith('s_waitcnt vmcnt(10)') and 'DTV' not in l:
                out.append(f's_waitcnt vmcnt({10 * (D - 1)})                  // ring: iteration j k1 half landed'); n['w1'] += 1; continue
            if l.startswith('s_waitcnt vmcnt(9)'):
                out.append(f's_waitcnt vmcnt({9 + 10 * (D - 2)})                  // ring: iteration j+1 k0 half landed'); n['w2'] += 1; continue
    out.append(l)
    if k == c:   # preloop: fill iterations 2..N-1 (main-loop entry only)
        for it in range(2, D):
            out += [f'/* ring: preloop iteration {it} */', 's_add_u32 s[sgprSrdB], s[sgprSrdB], 256', 's_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0',
                    's_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256', 's_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0',
                    's_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256', 's_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0']
            out += gr_adv('sgprLocalWriteBaseAddrB') + gr_adv('sgprLocalWriteBaseAddrMXSA') + gr_adv('sgprLocalWriteBaseAddrMXSB')
            out += grp2
        out += ['s_mov_b32 s90, 0                          // ring LR stage counter']
t = '\n'.join(out)
assert 's_mov_b32 s90, 0' in t
# s90 must be 0 also on the SkipToNGLL / SkipToNLL paths: init before the first preloop LR swap
t = t.replace('/* PRELOOP start */', '/* PRELOOP start */\ns_mov_b32 s90, 0\ns_mov_b32 s92, 0\ns_mov_b32 s93, 0\ns_mov_b32 s94, 0', 1)
t = t.replace('.amdhsa_next_free_sgpr 92 ', '.amdhsa_next_free_sgpr 100 ')
t = re.sub(r'(\.sgpr_count:\s+)92', r'\g<1>100', t)
LDS = (N - 1) * S + 40960
t = t.replace('.amdhsa_group_segment_fixed_size 81920 ', f'.amdhsa_group_segment_fixed_size {LDS} ')
t = re.sub(r'(\.group_segment_fixed_size:\s+)81920', rf'\g<1>{LDS}', t)
open(dst, 'w').write(t)
print(dst, 'ring', N, n, 'grp2 lines', len(grp2))
