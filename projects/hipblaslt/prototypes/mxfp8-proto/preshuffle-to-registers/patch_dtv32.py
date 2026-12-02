#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Direct-to-VGPR preshuffled weight (A) loads for the final T=32 chain kernel (devchain chain256/lean-p.s).

usage: patch_dtv32.py SRC.s DST.s [r4|r3]
SRC: MT32x32x256, one wave, 3-stage LDS ring (3 tiles in flight, refill of the consumed stage issued after
its ds_reads and before the MFMAs), COL16_4R16 preshuffled weights (aiter shuffle_weight(W,(16,16))).
For each 16-row group the 16x128 MFMA A panel is 2048 contiguous bytes and lane l's 32 operand bytes are at
16*l and 16*l+1024, so the 8 existing buffer_load ... lds A loads (voffset v1 = 16*lane, soffset 0 or
s56 = 16*K, imm 0/1024/2048/3072) land the exact MFMA operands when retargeted to VGPRs:
  buf+0..7   = A[rows 0-15,  K 0-127]  (soff 0,   imm 0/1024)
  buf+8..15  = A[rows 16-31, K 0-127]  (soff s56, imm 0/1024)
  buf+16..23 = A[rows 0-15,  K128-255] (soff 0,   imm 2048/3072)
  buf+24..31 = A[rows 16-31, K128-255] (soff s56, imm 2048/3072)
The A ds_reads disappear; B and the scales keep the LDS ring unchanged. Per tile the VMEM op count is still
18 (8 A + 8 B + 2 scales), so every vmcnt in the ring is unchanged.
Modes:
  r4 (default): 4 register buffers (v[20:51], v[112:143], v[144:175], v[176:207]); tile t+3 is issued into
      buffer (t+3)%4 = (t-1)%4 at the same point as the LDS refill (before the MFMAs of tile t), so the load
      issue schedule is identical to the LDS kernel.
  r3: 3 register buffers (v[20:51], v[112:175]); tile t+3 reuses tile t's buffer, so its A loads are issued
      after tile t's MFMAs (+WAR nops); B/scale refills stay before the MFMAs.
The loop is unrolled by the buffer count (register buffers cannot be indexed); the drain is emitted per phase.
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
mode = sys.argv[3] if len(sys.argv) > 3 else 'r4'
NB = {'r4': 4, 'r3': 3}[mode]
BUF = [20, 112, 144, 176][:NB]
L = open(src).read().split('\n')

i_pro = L.index('/* prologue: tile 0 */')
i_end = L.index('/* ===== end pipeline hack ===== */')
i_main = L.index('label_PP_Main:')
i_refill = L.index('/* refill this stage with tile i+N */', i_main)
i_mf = next(i for i in range(i_refill, i_end) if L[i].startswith('v_mfma'))
i_lr0 = i_main + 2  # after s_waitcnt vmcnt(36)
i_lrw = next(i for i in range(i_main, i_refill) if L[i].startswith('s_waitcnt lgkmcnt(0)'))
lr_block = L[i_lr0:i_lrw]
refill = L[i_refill + 1:i_mf]
mfma = L[i_mf:i_mf + 8]
assert all(l.startswith('v_mfma') for l in mfma) and not L[i_mf + 8].startswith('v_mfma')
tailer = L[i_mf + 8:i_mf + 8 + 5]  # ring advance (3) + 2 nops
assert tailer[0].startswith('s_add_u32 s96') and tailer[4].startswith('s_nop 7'), tailer

a_lr = re.compile(r'^(v_add_u32 v10[01], s96|ds_read_b128 v\[(20|24|28|32|36|40|44|48):)')
lr_noA = [l for l in lr_block if not a_lr.match(l)]
assert len(lr_block) - len(lr_noA) == 10, len(lr_block) - len(lr_noA)
a_gr = re.compile(r'^(s_add_u32 s98,|s_add_u32 m0, s98,|buffer_load_dwordx4 v1, s\[sgprSrdA:sgprSrdA\+3\])')
refill_noA = [l for l in refill if not a_gr.match(l)]
assert len(refill) - len(refill_noA) == 17, len(refill) - len(refill_noA)
i_adv = next(i for i, l in enumerate(refill_noA) if 'SrdA], s[sgprSrdA], 4096' in l)
refill_B, refill_adv = refill_noA[:i_adv], refill_noA[i_adv:]
AQ = [(0, '0', 0), (4, '0', 1024), (8, 's56', 0), (12, 's56', 1024),
      (16, '0', 2048), (20, '0', 3072), (24, 's56', 2048), (28, 's56', 3072)]


def dtv(b):
    r = BUF[b]
    return [f'/* DTV A tile -> v[{r}:{r + 31}] */'] + [
        f'buffer_load_dwordx4 v[{r + q}:{r + q + 3}], v1, s[sgprSrdA:sgprSrdA+3], {so} offen offset:{im} nt'
        for q, so, im in AQ]


AMAP = {20: 0, 28: 8, 36: 16, 44: 24}
mfr = re.compile(r'^(v_mfma_scale_f32_16x16x128_f8f6f4 acc\[\d+:\d+\], )v\[(\d+):(\d+)\](, .*)$')


def mf(b):
    out = []
    for l in mfma:
        m = mfr.match(l); r = BUF[b] + AMAP[int(m.group(2))]
        out.append(f'{m.group(1)}v[{r}:{r + 7}]{m.group(4)}')
    return out


def tile_compute(b, wait, refill_into=None):
    """LR(B, scales) + optional refill of tile i+3 + MFMAs on A buffer b."""
    o = [f's_waitcnt vmcnt({wait}) // tile i landed (A regs + B/scales LDS)'] + lr_noA + \
        ['s_waitcnt lgkmcnt(0) // LR done; stage free for refill']
    if refill_into is not None:
        o += ['/* refill: tile i+3 */']
        if mode == 'r4':
            o += dtv(refill_into)
        o += refill_B + refill_adv
    o += mf(b) + tailer
    if refill_into is not None and mode == 'r3':
        # tile i+3's A reuses the buffer just read by the MFMAs above; SRD A was already advanced.
        o += ['s_sub_u32 s[sgprSrdA], s[sgprSrdA], 4096', 's_subb_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0'] + \
             dtv(refill_into) + \
             ['s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096', 's_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0']
    return o


pro = L[i_pro:L.index('label_PP_PrologueDone:')]
out_pro, tile, done = [], -1, set()
for l in pro:
    m = re.match(r'^/\* prologue: tile (\d) \*/', l)
    if m: tile = int(m.group(1))
    if a_gr.match(l):
        if tile not in done:
            out_pro += dtv(tile); done.add(tile)
        continue
    out_pro.append(l)
assert done == {0, 1, 2}

body = [f'/* ===== dtv32 ({mode}): preshuffled A direct to VGPRs, {NB} register buffers ===== */'] + out_pro
body += ['label_PP_PrologueDone:', 's_mov_b32 s96, 0 // ring: read from stage 0',
         's_cmp_le_u32 s[sgprLoopCounterL], 3', 's_cbranch_scc0 label_DTV_Steady',
         's_cmp_eq_u32 s[sgprLoopCounterL], 3', 's_cbranch_scc1 label_DTV_C0_D3',
         's_cmp_eq_u32 s[sgprLoopCounterL], 2', f's_cbranch_scc1 label_DTV_C{(NB - 1) % NB}_D2',
         f's_branch label_DTV_C{(NB - 2) % NB}_D1',
         'label_DTV_Steady:', 's_sub_u32 s97, s[sgprLoopCounterL], 3 // steady iterations']
for p in range(NB):
    body += [f'label_DTV_M{p}:'] + tile_compute(p, 36, (p + 3) % NB) + \
            ['s_sub_u32 s97, s97, 1', 's_cmp_eq_u32 s97, 0', f's_cbranch_scc1 label_DTV_C{(p + 1) % NB}_D3']
body += ['s_branch label_DTV_M0']
for c in range(NB):
    for k, (lab, w) in enumerate((('D3', 36), ('D2', 18), ('D1', 0))):
        body += [f'label_DTV_C{c}_{lab}:'] + tile_compute((c + k) % NB, w)
    body += ['s_branch label_SkipToEnd']

t = '\n'.join(L[:i_pro] + body + L[i_end:])
acc = BUF[-1] + 32
for a, b in ((r'(\.amdhsa_accum_offset )112 ', rf'\g<1>{acc} '), (r'(\.amdhsa_next_free_vgpr )128 ', rf'\g<1>{acc + 16} '),
             (r'(\.vgpr_count:\s+)112\b', rf'\g<1>{acc}')):
    t, n = re.subn(a, b, t); assert n == 1, a
open(dst, 'w').write(t)
print(dst, mode, 'buffers', BUF, 'accum_offset', acc)
