#!/usr/bin/env python3
"""Preshuffled weights straight to registers for the MT128x96x256 FlyDSL-orientation kernel (n2048 asm prototype,
preshuffle-to-registers).

usage: patch_dtv128.py SRC.s DST.s [il]
SRC: develop e20e1a01 TensileLite MT128x96x256 MI16x16x128 MIWaveTile [2,6] WaveGroup [4,1] (4 waves, each owns 32
weight rows), DU256, PGR2, StreamK 3 (cfg/f128.yaml). Weights must be AITER shuffle_weight(W, (16, 16)) (COL16_4R16):
per 16-row group, one 256-K iteration is 4096 contiguous bytes, lane l's MFMA operand halves at 256*(l/16) + 16*(l%16)
(+0/+1024 for K 0-127, +2048/+3072 for K 128-255); row group g starts at g*16*K.
- Two register buffers (FlyDSL bd2): even iterations X = v[20:51] (the generator's A operand registers), odd
  iterations Y = v[160:191]. Iteration j+1's weights are loaded during iteration j into the other buffer, in the 8
  slots of the generated A GR-to-LDS loads (one for one, so the generated vmcnt waits keep their meaning for B and the
  scales). A ds_reads are removed.
- Extra waits: before each partition's first MFMA, vmcnt(12) / vmcnt(11) (loads issued after that partition's DTV).
- Preloop: DTV(0) replaces iteration 0's A loads; iteration 1's A loads become dummy dword loads (count padding).
  NGLL issues DTV(n-1) after its first vmcnt(0) (its later vmcnt(0) becomes vmcnt(8)); NLL waits vmcnt(4) first.
- SGPRs s[88:91] DTV SRD (copy of SrdA at the preloop), s92 = 16*K; VGPRs v252 lane offset, v253 dummy.
"il": wave w owns row groups w and w+4 (interleaved) instead of 2w and 2w+1 (diagnostic for the layout).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
il = 'il' in sys.argv[3:]
L = open(src).read().split('\n')
X, Y = 28, 220
PAR = {'MAINLOOP_C0': 0, 'MAINLOOP_C1': 1, 'NGLL_C1': 0, 'NLL_C1': 1, 'NGLL_C0': 1, 'NLL_C0': 0}
i0 = L.index('/* PRELOOP start */')
iend = next(i for i, l in enumerate(L) if l.startswith('label_SkipToEnd:'))  # K-tail loop and epilogue untouched
body = '\n'.join(L[i0:iend])
for r in range(88, 94):
    assert not re.search(rf'\bs{r}\b|s\[{r}:', body), f's{r} in use'
assert not re.search(r'\bv(22[0-9]|23[0-9]|24[0-9]|25[0-5])\b|v\[(22|23|24|25)\d:', body)

def dtv(buf, slot):
    """DTV load for A slot 0..7 into buffer base buf (slot k: part k//4, subtile (k%4)//2, half k%2)."""
    part, sub, half = slot // 4, (slot % 4) // 2, slot % 2
    r = buf + 16 * part + 8 * sub + 4 * half
    off = 2048 * part + 1024 * half
    so = 's92' if sub else '0'
    out = [f'buffer_load_dwordx4 v[{r}:{r + 3}], v252, s[88:91], {so} offen offset:{off}   // DTV part{part} sub{sub} half{half}']
    if slot == 7:
        out += ['s_add_u32 s88, s88, 4096                     // DTV: next K iteration', 's_addc_u32 s89, s89, 0']
    return out

setup = ['/* DTV setup (n2048): SRD copy of SrdA, lane offset, 16*K */',
         's_mov_b64 s[88:89], s[sgprSrdA:sgprSrdA+1]', 's_mov_b32 s90, 0x80000000', 's_mov_b32 s91, s[sgprSrdA+3]',
         's_lshl_b32 s92, s[sgprStrideA0I], 4               // 16*K bytes per row group',
         'v_lshrrev_b32 v252, 6, v[vgprSerial]                 // wave',
         f'v_lshlrev_b32 v252, {0 if il else 1}, v252                 // first row group of the wave',
         'v_mul_lo_u32 v252, s92, v252',
         'v_and_b32 v253, 63, v[vgprSerial]', 'v_lshrrev_b32 v254, 4, v253', 'v_lshlrev_b32 v254, 8, v254',
         'v_and_b32 v253, 15, v253', 'v_lshlrev_b32 v253, 4, v253',
         'v_add3_u32 v252, v252, v253, v254                    // g*16K + 256*(l/16) + 16*(l%16)']
if il:
    setup.append('s_lshl_b32 s92, s92, 2                          // il: second row group is w+4')
agr = re.compile(r'^buffer_load_dwordx4 v[89], s\[sgprSrdA:sgprSrdA\+3\]')
mf = re.compile(r'^(v_mfma_scale_f32_16x16x128_f8f6f4 acc\[\d+:\d+\], )v\[(\d+):(\d+)\](, .*)$')
out = L[:i0 + 1] + setup
copy, slot, pre_cnt, nnew = None, 0, 0, {'dtv': 0, 'dummy': 0, 'ards': 0, 'mfma': 0, 'wait': 0}
first_mfma_part = None
ngll_first_wait = False
for i in range(i0 + 1, iend):
    l = L[i]; s = l.split('//')[0].strip()
    m = re.match(r'^/\* ((MAINLOOP|NGLL|NLL)_C[01](?:_INIT|_FUSED)?) start \*/', l)
    if m:
        copy = m.group(1).replace('_INIT','').replace('_FUSED',''); slot = 0; first_mfma_part = {0: True, 1: True}; ngll_first_wait = copy.startswith('NGLL')
        out.append(l); continue
    if re.match(r'^/\* (MAINLOOP|NGLL|NLL)_C[01](?:_INIT|_FUSED)? end \*/', l):
        out.append(l); continue
    if '/* partition=1' in l and copy:
        out.append(l); continue
    if agr.match(s):
        if copy is None:  # preloop (only place outside the copies with A loads before label_SkipToEnd)
            if pre_cnt < 8:
                out += dtv(X, pre_cnt); nnew['dtv'] += 1
            else:
                out.append('buffer_load_dword v253, v252, s[88:91], 0 offen offset:0   // DTV count padding'); nnew['dummy'] += 1
            pre_cnt += 1; continue
        assert copy.startswith('MAINLOOP'), (copy, l)
        buf = Y if PAR[copy] == 0 else X  # loads for iteration j+1
        out += dtv(buf, slot); slot += 1; nnew['dtv'] += 1; continue
    if re.match(r'^ds_read_b128 v\[\d+:\d+\], v\d+ offset:\d+\s+// SubtileA\[', l):
        nnew['ards'] += 1; continue
    mm = mf.match(s)
    if mm and copy:
        a = int(mm.group(2)); assert a in (28, 36, 44, 52), l
        part = 0 if a in (28, 36) else 1
        if first_mfma_part[part]:
            first_mfma_part[part] = False
            if copy.startswith('MAINLOOP') or (copy.startswith('NGLL') and part == 0):
                out.append(f's_waitcnt vmcnt({12 if part == 0 else 11})                 // DTV(j) part{part} landed'); nnew['wait'] += 1
            if copy.startswith('NLL') and part == 0:
                out.append('s_waitcnt vmcnt(4)                  // DTV(n-1) part0 landed'); nnew['wait'] += 1
        base = X if PAR[copy] == 0 else Y
        r = base + (a - 28)
        out.append(f'{mm.group(1)}v[{r}:{r + 7}]{mm.group(4)}'); nnew['mfma'] += 1; continue
    if mm and not copy:
        raise SystemExit('MFMA in preloop?')
    if copy and copy.startswith('NGLL') and s.startswith('s_waitcnt vmcnt('):
        if ngll_first_wait:
            ngll_first_wait = False
            assert s == 's_waitcnt vmcnt(0)', s
            out.append(l)
            buf = Y if PAR[copy] == 0 else X
            out.append('/* DTV(n-1) issued in NGLL */')
            for k in range(8): out += dtv(buf, k)
            continue
        assert s == 's_waitcnt vmcnt(0)', s
        out.append('s_waitcnt vmcnt(8)                      // DTV(n-1) may stay in flight'); continue
    out.append(l)
out += L[iend:]
t = '\n'.join(out)
open(dst, 'w').write(t)
print(dst, nnew, 'il' if il else '')
