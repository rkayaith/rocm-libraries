#!/usr/bin/env python3
"""xmap.py IN.s OUT.s MAP : replace the hard-coded workgroup -> tile map of the n512c / route512 chain-B kernels
(M=1152 N=512 K=5120, MT64x48x256: 18 weight tiles (hipBLASLt wg0, M) x 11 token tiles (wg1, N), launch 198 WGs,
WGMXCC 8 + WGM 6 hard-coded twice: early DTV block and specialized prologue) by a per-XCD map.

Workgroups are dispatched round-robin over the 8 XCDs: XCD x = wg & 7, j = wg >> 3. Per XCD x the map has
(off, w0, bw, t0, n): j' = j + off, wg0 = w0 + j' % bw, wg1 = t0 + j' / bw, workgroups with j >= n exit at entry.
Launch grid = 8 * max(n) (printed). Maps:
  r4x2   2-D rectangles: weights 4 groups (5,5,4,4) x tokens 2 groups (6,5): X read by 4 XCDs, W by 2
  r2x4   weights 2 groups (9,9) x tokens 4 groups (3,3,3,2): X read by 2 XCDs, W by 4
  fly    FlyDSL _xcd order: XCD x runs tiles 25x .. 25x+24 (weight tile fastest): X read by ~1.6 XCDs, W by 8
  r8x1   weights 8 groups (3,3,2,2,2,2,2,2) x all 11 tokens: blocks of 33 / 22 - more than 32 CUs, diagnostic only
"""
import sys, re
src, dst, name = sys.argv[1:4]
KOFF = sys.argv[4] if len(sys.argv) > 4 else None   # diagnostic: per-XCD K start offsets 'o0,o1,..,o7' (tiles), bases only, no wrap
WT, TT = 18, 11
def rect(wg, tg):
    ws, w = [], 0
    for c in wg: ws.append((w, c)); w += c
    ts, t = [], 0
    for c in tg: ts.append((t, c)); t += c
    assert w == WT and t == TT
    m = []
    for x in range(8):
        (w0, bw), (t0, bt) = ws[x % len(wg)], ts[x // len(wg)]
        m.append(dict(off=0, w0=w0, bw=bw, t0=t0, n=bw * bt))
    return m
MAPS = {
    'r4x2': lambda: rect([5, 5, 4, 4], [6, 5]),
    'r2x4': lambda: rect([9, 9], [3, 3, 3, 2]),
    'r8x1': lambda: rect([3, 3, 2, 2, 2, 2, 2, 2], [11]),
    'fly': lambda: [dict(off=25 * x, w0=0, bw=WT, t0=0, n=min(25, WT * TT - 25 * x)) for x in range(8)],
    # diagnostics (wrong output): 20 tiles per XCD; dsame = every XCD runs the same 4 x 5 block (identical lines requested
    # by all 8 XCDs at the same time), ddist = 8 disjoint 4 x 5 blocks (same L2-miss traffic, 8x the unique data)
    'dsame': lambda: [dict(off=0, w0=0, bw=4, t0=0, n=20) for x in range(8)],
    'ddist': lambda: [dict(off=0, w0=4 * (x % 4), bw=4, t0=5 * (x // 4), n=20) for x in range(8)],
}
m = MAPS[name]()
tiles = set()
for x, e in enumerate(m):
    for j in range(e['n']):
        jj = j + e['off']; tiles.add((e['w0'] + jj % e['bw'], e['t0'] + jj // e['bw']))
assert name.startswith('d') or (tiles == {(a, b) for a in range(WT) for b in range(TT)} and sum(e['n'] for e in m) == WT * TT), 'map does not cover the tiles once'
for e in m:
    e['R'] = -(-65536 // e['bw'])
    for jj in range(e['off'], e['off'] + e['n']): assert (jj * e['R']) >> 16 == jj // e['bw']
    assert e['off'] < 256 and e['w0'] < 32 and e['t0'] < 16 and e['bw'] < 32 and e['n'] < 64
grid = 8 * max(e['n'] for e in m)

def table(reg, vals):
    out = [f's_mov_b32 {reg}, {vals[0]:#x}']
    for x in range(1, 8):
        if vals[x] != vals[x - 1] or True:
            out += [f's_cmp_eq_u32 s90, {x}', f's_cselect_b32 {reg}, {vals[x]:#x}, {reg}']
    return out
P = [e['off'] | e['w0'] << 8 | e['t0'] << 13 | e['bw'] << 17 | e['n'] << 22 for e in m]
def mapcode(tag, both):
    """wg0 -> s88 (and wg1 -> s89 if both); clobbers s90-s93, scc."""
    c = [f'/* rotgap xmap {name}: per-XCD tile map ({tag}) */', 's_and_b32 s90, s13, 7                   // XCD', 's_lshr_b32 s91, s13, 3                  // j']
    c += table('s92', P) + table('s93', [e['R'] for e in m])
    if tag == 'early':
        c += ['s_bfe_u32 s89, s92, 0x60016                // n', 's_cmp_ge_u32 s91, s89', 's_cbranch_scc1 label_XMap_Exit']
    c += ['s_bfe_u32 s89, s92, 0x80000                // off', 's_add_u32 s91, s91, s89                 // j\'',
          's_mul_i32 s93, s91, s93', 's_lshr_b32 s93, s93, 16                // q = j\' / bw',
          's_bfe_u32 s89, s92, 0x50011                // bw', 's_mul_i32 s89, s93, s89', 's_sub_u32 s91, s91, s89                 // j\' % bw',
          's_bfe_u32 s89, s92, 0x50008                // w0', 's_add_u32 s88, s89, s91                 // wg0']
    if both:
        c += ['s_bfe_u32 s89, s92, 0x4000d                // t0', 's_add_u32 s89, s89, s93                 // wg1']
    return '\n'.join(c) + '\n'
s = open(src).read()
# early DTV block: from the wg copy to the WorkGroup0 division
a = s.index('s_mov_b32 s88, s13                                 // wg\n')
b = s.index('s_mul_hi_u32 s88, s88, s89                         // WorkGroup0 = wgSerial / div\n', a)
b = s.index('\n', b) + 1
s = s[:a] + mapcode('early', False) + s[b:]
# specialized prologue: from the wg copy to WorkGroup1
a = s.index('s_mov_b32 s88, s13\ns_cmp_lt_u32 s88, 192\n')
b = s.index('s_add_u32 s3, s3, s91                  // WorkGroup1\n', a)
b = s.index('\n', b) + 1
s = s[:a] + mapcode('spro', True) + 's_mov_b32 s2, s88                       // WorkGroup0\ns_mov_b32 s3, s89                       // WorkGroup1\n' + s[b:]
# exit path for the padding workgroups (before any vector memory operation)
k = s.index('label_common_kernel_entry:')
k = s.index('\n', s.index('// Kernel End', k)) + 1 if False else s.rindex('s_endpgm')
k = s.index('\n', k) + 1
s = s[:k] + 'label_XMap_Exit:\ns_waitcnt lgkmcnt(0)\ns_endpgm\n' + s[k:]
if KOFF:   # diagnostic (wrong output): X / W SRD bases start o(XCD) K tiles later and run past the end (no wrap)
    o = [int(v) for v in KOFF.split(',')]; assert len(o) == 8
    def koff(reg, unit):
        c = ['s_and_b32 s90, s13, 7'] + table('s92', [v * unit for v in o])
        return '\n'.join(c + [f's_add_u32 s{reg}, s{reg}, s92', f's_addc_u32 s{reg + 1}, s{reg + 1}, 0']) + '\n'
    a = s.index('s_addc_u32 s85, s21, 0  // SRD base = A + tile start\n'); a = s.index('\n', a) + 1
    s = s[:a] + koff(84, 4096) + s[a:]
    a = s.index('s_add_u32 s60, s24, s60\ns_addc_u32 s61, s25, 0\n'); a = s.index('\n', s.index('\n', a) + 1) + 1
    s = s[:a] + koff(60, 256) + s[a:]
open(dst, 'w').write(s)
print(f'{dst} map {name} grid {grid}', [(e["off"], e["w0"], e["bw"], e["t0"], e["n"]) for e in m])
