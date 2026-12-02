#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Direct-to-VGPR preshuffled weight (A) loads for the t512 ring kernel (close512 asm prototype).

usage: patch_dtv.py SRC.s DST.s     SRC: d128-pt-r4d3nobar-lal-p.s (COL16_4R16 weights; or a
patch_pw.py output of it). K % 128 == 0 (the tail loop keeps the LDS path, never entered).
Each wave loads its own 64 weight rows straight into MFMA operand registers: per 16x128 subtile
i, lane l loads 16 B at panel offset 256*(l/16) + 16*(l%16) and +1024 (the halves the LDS path
reads with ds_read_b128 v2 / v4), 8 coalesced 1 KB dwordx4 loads per DU128 iteration. Two
register buffers: even iterations v[120:151], odd v[152:183]; iteration j+1 is issued at the start
of iteration j. A leaves LDS (A GR-to-LDS loads and A ds_reads removed); B and the scales keep
the 4-stage LDS ring. vmcnt: steady-state stream DTV(8) [S(2) odd] B(2); first-MFMA wait
vmcnt(12) even / (10) odd; the ring's mid-iteration wait becomes vmcnt(20). The preloop mimics
two steady-state iterations with 8 dummy dword loads; DTV(0) goes with the first B/scale stage.
SRD s[96:99] (copy of SrdA at iteration 0), offsets v184..v187, dummy target v188.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
R = {0: 120, 1: 152}

def dtv(buf):
    o = [f'/* DTV A -> v[{R[buf]}:{R[buf] + 31}] */']
    for i in range(4):
        r = R[buf] + 8 * i
        o += [f'buffer_load_dwordx4 v[{r}:{r + 3}], v{184 + i}, s[96:99], 0 offen offset:0',
              f'buffer_load_dwordx4 v[{r + 4}:{r + 7}], v{184 + i}, s[96:99], 0 offen offset:1024']
    return o + ['s_add_u32 s96, s96, 2048', 's_addc_u32 s97, s97, 0']

dummy = ['/* DTV vmcnt padding (one iteration of A loads) */'] + ['buffer_load_dword v188, v184, s[96:99], 0 offen offset:0'] * 8
setup = ['/* DTV setup: SRD copy (iteration 0) and per-lane/subtile offsets */',
         's_mov_b64 s[96:97], s[sgprSrdA:sgprSrdA+1]', 's_mov_b32 s98, 0x10000000', 's_mov_b32 s99, s[sgprSrdA+3]',
         'v_lshrrev_b32 v184, 6, v[vgprSerial]', 'v_and_b32 v184, 1, v184',
         's_lshl_b32 s92, s[sgprStrideA0I], 6', 'v_mul_lo_u32 v184, s92, v184',
         'v_and_b32 v185, 63, v[vgprSerial]', 'v_lshrrev_b32 v186, 4, v185', 'v_lshlrev_b32 v186, 8, v186',
         'v_and_b32 v185, 15, v185', 'v_lshlrev_b32 v185, 4, v185', 'v_add3_u32 v184, v184, v185, v186',
         's_lshl_b32 s92, s[sgprStrideA0I], 4', 'v_add_u32 v185, s92, v184', 'v_add_u32 v186, s92, v185', 'v_add_u32 v187, s92, v186']
agr = lambda l: l.startswith('buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3]') and l.split('//')[0].rstrip().endswith('lds')
ard = re.compile(r'^ds_read_b128 v\[(\d+):\d+\], v[24] offset')
mf = re.compile(r'^(v_mfma_scale_f32_16x16x128_f8f6f4 acc\[\d+:\d+\], )v\[(\d+):(\d+)\], v\[(\d+):(\d+)\](.*)$')
i0 = next(i for i, l in enumerate(L) if l.startswith('s_cbranch_scc1 label_SkipPreloopGR'))
iLoop = L.index('label_LoopBeginL:'); iEnd = L.index('label_SkipToEnd:')
out = L[:i0 + 1]; stage = 0; first = True; copy = None; w1 = False
W1 = {'MAINLOOP_C0': 12, 'MAINLOOP_C1': 10, 'NGLL_C1': 12, 'NGLL_C0': 10, 'NLL_C1': 0, 'NLL_C0': 0}
NXT = {'MAINLOOP_C0': 1, 'MAINLOOP_C1': 0, 'NGLL_C1': 1, 'NGLL_C0': 0}
n = {'agr': 0, 'ard': 0, 'mfma': 0}
for i in range(i0 + 1, iEnd):
    l = L[i]
    if i < iLoop:
        if l.startswith('s_cbranch_scc1 label_SubtilePreloopNoMT1') or l.startswith('/* ring: preloop A/B stage 2 */'):
            stage += 1; first = True
        if agr(l):
            n['agr'] += 1
            if first: out += (setup + dtv(0)) if stage == 0 else dummy; first = False
            continue
        if 'ring: iteration 0 complete' in l:
            out.append('s_waitcnt vmcnt(22)                 // DTV: iteration 0 B/S + DTV(0)'); continue
    else:
        m = re.match(r'^/\* ((MAINLOOP|NGLL|NLL)_C[01]) start \*/', l)
        if m:
            copy = m.group(1); w1 = False; out.append(l)
            if copy in NXT: out += dtv(NXT[copy])
            continue
        if agr(l): n['agr'] += 1; continue
        if l.startswith('s_waitcnt vmcnt(10)') and 'D=3 exact' in l:
            out.append('s_waitcnt vmcnt(20)                       // DTV ring: D=3 exact'); continue
        if l.startswith('s_waitcnt lgkmcnt(0)') and copy and not w1:
            out.append(f's_waitcnt vmcnt({W1[copy]}) lgkmcnt(0)            // DTV(j) landed'); w1 = True; continue
    mm = ard.match(l)
    if mm and 20 <= int(mm.group(1)) <= 48: n['ard'] += 1; continue
    mm = mf.match(l)
    if mm:
        a, b = int(mm.group(2)), int(mm.group(4)); assert b in (52, 60, 68, 76) and (a - 20) % 8 == 0
        r = R[0 if b in (52, 60) else 1] + (a - 20)
        out.append(f'{mm.group(1)}v[{r}:{r + 7}], v[{b}:{mm.group(5)}]{mm.group(6)}'); n['mfma'] += 1; continue
    out.append(l)
out += L[iEnd:]
open(dst, 'w').write('\n'.join(out))
print(dst, n, 'preloop stages', stage)
