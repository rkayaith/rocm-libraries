#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Direct-to-VGPR preshuffled weight (A) loads for the final T=128 chain kernel (close128 row 16, k/xp.s).

usage: patch_dtv128.py SRC.s DST.s [nodup]
SRC: MT64x64x256, 4 waves as 2x2 (wave w computes weight rows 32*(w%2)..+31), 3-stage LDS ring with
tiles i+1, i+2 in flight while tile i is consumed (refill of tile i-1's stage after the per-iteration barrier),
fast prologue that issues tiles 0 and 1 at kernel entry, COL16_4R16 preshuffled weights.
LDS version: wave w loads 16-row group w (4 x 1 KB loads per tile) and reads groups 2(w%2), 2(w%2)+1 from LDS.
DTV version: wave w loads its two 16-row groups straight into VGPRs, 8 x dwordx4 per tile:
  buf+0..7   = rows g0, K 0-127   (voffset vA0, imm 0/1024)      g0 = 2(w%2), vA0 = 16*lane + g0*16*K
  buf+8..15  = rows g0+1, K 0-127 (voffset vA1 = vA0 + 16*K)
  buf+16..23 = rows g0, K128-255  (vA0, imm 2048/3072)
  buf+24..31 = rows g0+1, K128-255 (vA1, imm 2048/3072)
Waves w and w+2 load the same 8 KB (A global/L2->CU traffic doubles vs the shared LDS tile).
3 register buffers v[108:139], v[140:171], v[172:203] (previously unused VGPRs; allocation unchanged at
240 arch + 16 acc); tile i+2 goes into buffer (i+2)%3 = (i-1)%3 at the LDS refill point, before tile i's
MFMAs. Per-wave VMEM ops per tile 10 -> 14 (8 A + 4 B + 2 scales), so ring waits vmcnt(10) -> vmcnt(14).
B and the scales keep the LDS ring and the barrier. Loop unrolled x3 (register buffers), drains per phase.
nodup (TIMING DIAGNOSTIC ONLY, numerically wrong): wave w loads only its LDS-version 16-row group w
(4 loads/tile, same global traffic and VMEM count as the LDS kernel) into registers and feeds it to both of its
A row-group MFMAs; isolates register landing from the duplicated A fetch.
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
nodup = len(sys.argv) > 3 and sys.argv[3] == 'nodup'
L = open(src).read().split('\n')
BUF = [108, 140, 172]
VA0, VA1 = 204, 205
PER_TILE = 10 if nodup else 14
AQ = [(0, VA0, 0), (4, VA0, 1024), (8, VA1, 0), (12, VA1, 1024),
      (16, VA0, 2048), (20, VA0, 3072), (24, VA1, 2048), (28, VA1, 3072)]
if nodup:
    AQ = [(0, VA0, 0), (4, VA0, 1024), (16, VA0, 2048), (20, VA0, 3072)]


def dtv(b, srd='s[sgprSrdA:sgprSrdA+3]', tag=''):
    r = BUF[b]
    return [f'/* DTV A tile{tag} -> v[{r}:{r + 31}] */'] + [
        f'buffer_load_dwordx4 v[{r + q}:{r + q + 3}], v{va}, {srd}, 0 offen offset:{im} nt'
        for q, va, im in AQ]


def voff(serial):
    if nodup:
        return [f'v_lshrrev_b32 v{VA0}, 6, {serial} // DTV nodup: wave id',
                f'v_mul_u32_u24 v{VA0}, 0x14000, v{VA0} // w*16*K (LDS-version row group)',
                f'v_add_u32 v{VA0}, v{VA0}, v1 // + lane*16']
    return [f'v_lshrrev_b32 v{VA0}, 6, {serial} // DTV: wave id',
            f'v_and_b32 v{VA0}, 1, v{VA0} // w%2',
            f'v_mul_u32_u24 v{VA0}, 0x28000, v{VA0} // (w%2)*2*16*K = g0*16*K',
            f'v_add_u32 v{VA0}, v{VA0}, v1 // + lane*16',
            f'v_add_u32 v{VA1}, 0x14000, v{VA0} // + 16*K (row group g0+1)']


out, i, n = [], 0, {'fpA': 0, 'nA': 0}
# 1) fast prologue (kernel entry): A loads of tiles 0/1 -> buffers 0/1
fp_a = re.compile(r'^buffer_load_dwordx4 v1, s\[88:91\], s61 offen offset:\d+ nt lds // c128fp A t(\d)$')
i_ring = L.index('label_C128_Ring:')
i_rpd = L.index('label_R_PrologueDone:')
i_main = L.index('label_R_Main:')
i_ek = L.index('/* ===== earlyk: split-K exchange at loop end ===== */')
seen = set()
for k in range(0, i_ring):
    l = L[k]
    if l == 'v_lshlrev_b32 v1, 4, v26 // A GR lane*16':
        out += [l] + voff('v0'); continue
    m = fp_a.match(l)
    if m:
        t = int(m.group(1)); n['fpA'] += 1
        if out and out[-1].startswith('s_add_u32 m0, s62'): out.pop()
        if t not in seen: out += dtv(t, 's[88:91]', f' {t} (fast prologue)'); seen.add(t)
        continue
    out.append(l)
assert n['fpA'] == 8 and seen == {0, 1}
# 2) ring setup + generic prologue tiles 0/1
a_gr = re.compile(r'^(s_add_u32 m0, s62, \d+ // preshuffle chunk|buffer_load_dwordx4 v1, s\[sgprSrdA:sgprSrdA\+3\], s56 offen offset:\d+ nt lds // preshuffle)')
tile = -1
for k in range(i_ring, i_rpd):
    l = L[k]
    if l == 'v_lshlrev_b32 v1, 4, v26 // A GR: lane*16':
        out += [l] + voff('v[vgprSerial]'); continue
    m = re.match(r'^/\* prologue tile (\d) \*/', l)
    if m: tile = int(m.group(1))
    if a_gr.match(l):
        n['nA'] += 1
        if l.startswith('buffer_load') and l.endswith('offset:0 nt lds // preshuffle'):
            out += dtv(tile, tag=f' {tile}')
        continue
    out.append(l)
assert n['nA'] == 16, n
# 3) LR-offset setup up to the steady-count line, unchanged
i_s59 = L.index('s_sub_u32 s59, s[sgprLoopCounterL], 2 // steady iterations (issue tile i+P)')
pre = L[i_rpd:i_s59]
# replace the original drain dispatch (last 4 lines before s59) with phase-aware dispatch
assert pre[-4:] == ['s_cmp_eq_u32 s[sgprLoopCounterL], 1', 's_cbranch_scc1 label_R_D1',
                    's_cmp_eq_u32 s[sgprLoopCounterL], 2', 's_cbranch_scc1 label_R_D2'], pre[-4:]
out += pre[:-4] + ['s_cmp_eq_u32 s[sgprLoopCounterL], 1', 's_cbranch_scc1 label_DTV_C2_D1',
                   's_cmp_eq_u32 s[sgprLoopCounterL], 2', 's_cbranch_scc1 label_DTV_C0_D2',
                   L[i_s59]]
# 4) loop body pieces from R_Main
body = L[i_main + 1:L.index('label_R_D2:')]
head = body[:3]
assert head[0].startswith('s_waitcnt vmcnt(10)') and head[2].startswith('s_barrier'), head
i_rf = body.index("/* refill tile i-1's stage with tile i+N-1 */")
i_rfe = max(k for k, l in enumerate(body) if l.startswith('s_cselect_b32 s60, 0, s60'))
refill = body[i_rf:i_rfe + 1]
refill_noA = [l for l in refill if not a_gr.match(l)]
assert len(refill) - len(refill_noA) == 8
i_lr = i_rfe + 1
i_mf = next(k for k in range(i_lr, len(body)) if body[k].startswith('v_mfma'))
lr = body[i_lr:i_mf]
mf = body[i_mf:]
mfma = [l for l in mf if l.startswith('v_mfma')]
assert len(mfma) == 8
i_after = max(k for k, l in enumerate(mf) if l.startswith('v_mfma')) + 1
tail = mf[i_after:i_after + 5]
assert tail[0].startswith('s_add_u32 s61') and tail[4].startswith('s_nop 7'), tail
a_lr = re.compile(r'^(v_add_u32 v10[01], s61|ds_read_b128 v\[(20|24|28|32|36|40|44|48):)')
lrB = [l for l in lr if not a_lr.match(l) and not l.startswith('s_waitcnt')]
assert len(lr) - len(lrB) == 11, len(lr) - len(lrB)
AMAP = {20: 0, 28: 0, 36: 16, 44: 16} if nodup else {20: 0, 28: 8, 36: 16, 44: 24}
mfr = re.compile(r'^(v_mfma_scale_f32_16x16x128_f8f6f4 acc\[\d+:\d+\], )v\[(\d+):(\d+)\](, .*)$')


def mfb(b, lines):
    o = []
    for l in lines:
        m = mfr.match(l); r = BUF[b] + AMAP[int(m.group(2))]
        o.append(f'{m.group(1)}v[{r}:{r + 7}]{m.group(4)}')
    return o


def tile_compute(b, wait, refill_into=None):
    o = [f's_waitcnt vmcnt({wait}) // tile i landed (own A regs + B/scale DTL)', 's_waitcnt lgkmcnt(0)',
         's_barrier // all waves: tile i landed, tile i-1 consumed']
    if refill_into is not None:
        o += [refill_noA[0]] + dtv(refill_into, tag=' i+2') + refill_noA[1:]
    # B K-half 0 (4) + scales (2) + B K-half 1 (4); MFMA K0 needs the first 6
    o += lrB + ['s_waitcnt lgkmcnt(4) // B K0 + scales'] + mfb(b, mfma[:4]) + \
         ['s_waitcnt lgkmcnt(0)'] + mfb(b, mfma[4:]) + tail
    return o


for p in range(3):
    out += [f'label_DTV_M{p}:' if p else 'label_R_Main:'] + tile_compute(p, PER_TILE, (p + 2) % 3) + \
           ['s_sub_u32 s59, s59, 1', 's_cmp_eq_u32 s59, 0', f's_cbranch_scc1 label_DTV_C{(p + 1) % 3}_D2']
out += ['s_branch label_R_Main']
for c in range(3):
    out += [f'label_DTV_C{c}_D2:'] + tile_compute(c, PER_TILE)
    out += [f'label_DTV_C{c}_D1:'] + tile_compute((c + 1) % 3, 0)
    out += ['s_branch label_DTV_LoopEnd']
out += ['label_DTV_LoopEnd:']
out += L[i_ek:]
t = '\n'.join(out)
t = t.replace('/* ===== t128 ring hack: 3p2i ===== */', '/* ===== t128 ring hack: 3p2i + dtv128 (A direct to VGPRs) ===== */')
open(dst, 'w').write(t)
print(dst, n)
