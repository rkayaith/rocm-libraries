#!/usr/bin/env python3
"""tile48 port of close512 patch_dtv44.py: direct-to-VGPR preshuffled weight (A) loads.

tile48 changes: SRC is a t48 kernel (MT64x48, same A path as f44); temp s80 -> s91; register
budget rewritten for the t48 header (accum offset 96 -> 156, sgprs 84 -> 92).

Original docstring (close512, f44):

usage: patch_dtv44.py SRC.s DST.s
SRC: kernels/f44.s, TensileLite develop MT64x64x256 MI16x16x128 MIWaveTile [1,4] MIWaveGroup [4,1]
(4 waves, each owns 16 weight rows), DU256, PGR2, no split (144 WGs). Weights must be aiter
shuffle_weight(W, (16, 16)) (COL16_4R16): per 16-row group the 16x128 MFMA A panel is 2048
contiguous bytes, lane l's operand halves at 256*(l/16) + 16*(l%16) and +1024. So wave w loads
its 16 rows x 256 K per iteration as 4 coalesced 1 KB dwordx4 loads at one VGPR offset
(w*16*K + 256*g + 16*row) and imm offsets 0/1024 (K 0-127) and 2048/3072 (K 128-255).
Two register buffers (FlyDSL bd2): even iterations v[120:135], odd v[136:151]; iteration j+1 is
issued at the start of iteration j (one iteration of latency hidden). A no longer uses LDS
(A GR-to-LDS loads and A ds_reads removed); B and the scales keep the generated LDS path.
vmcnt: the steady-state stream keeps 10 ops/iteration (DTV 4 replace A 4), the MFMA k0 wait is
vmcnt(10), the existing waits are unchanged; preloop: DTV(0) replaces the iteration-0 A loads,
4 dummy dword loads stand in for the iteration-1 A loads so the counts hold from iteration 0.
NGLL issues DTV(n-1), its vmcnt(0) waits become vmcnt(4); NLL waits vmcnt(0).
SRD s[84:87] (copy of SrdA before the preloop), voffset v152, dummy v153.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
R = {0: 120, 1: 136}
PAR = {'MAINLOOP_C0': 0, 'MAINLOOP_C1': 1, 'NGLL_C1': 0, 'NLL_C1': 1, 'NGLL_C0': 1, 'NLL_C0': 0}

def dtv(buf):
    r = R[buf]
    return [f'/* DTV A -> v[{r}:{r + 15}] */'] + \
           [f'buffer_load_dwordx4 v[{r + 4 * q}:{r + 4 * q + 3}], v152, s[84:87], 0 offen offset:{1024 * q}' for q in range(4)] + \
           ['s_add_u32 s84, s84, 4096', 's_addc_u32 s85, s85, 0']

dummy = ['/* DTV vmcnt padding: 4 loads stand in for the iteration-1 A loads */'] + \
        ['buffer_load_dword v153, v152, s[84:87], 0 offen offset:0'] * 4
setup = ['/* DTV setup: SRD copy (iteration 0) and lane offset */',
         's_mov_b64 s[84:85], s[sgprSrdA:sgprSrdA+1]', 's_mov_b32 s86, 0x10000000', 's_mov_b32 s87, s[sgprSrdA+3]',
         'v_lshrrev_b32 v152, 6, v[vgprSerial]', 's_lshl_b32 s91, s[sgprStrideA0I], 4   // 16*K per wave rowgroup',
         'v_mul_lo_u32 v152, s91, v152', 'v_and_b32 v153, 63, v[vgprSerial]', 'v_lshrrev_b32 v150, 4, v153',
         'v_lshlrev_b32 v150, 8, v150', 'v_and_b32 v153, 15, v153', 'v_lshlrev_b32 v153, 4, v153',
         'v_add3_u32 v152, v152, v153, v150                // w*16K + 256*g + 16*row']
agr = lambda l: l.startswith('buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3]') or l.startswith('buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3]')
ard = re.compile(r'^ds_read_b128 v\[(20|24|28|32):\d+\], v[35] offset')
mf = re.compile(r'^(v_mfma_scale_f32_16x16x128_f8f6f4 acc\[\d+:\d+\], )v\[(\d+):(\d+)\](, .*)$')
i0 = L.index('/* PRELOOP start */'); iLoop = L.index('label_LoopBeginL:'); iEnd = L.index('label_SkipToEnd:')
out = L[:i0]; n = {'agr': 0, 'ard': 0, 'mfma': 0, 'w': 0}
grp = 0; placed = False; copy = None; first_w = False
for i in range(i0, iEnd):
    l = L[i]
    if i < iLoop:
        if l.startswith('s_waitcnt vmcnt(0)') and grp == 0: grp = 1; placed = False
        if agr(l):
            n['agr'] += 1
            if not placed:
                out += (setup + dtv(0)) if grp == 0 else dummy
                placed = True
            continue
    else:
        m = re.match(r'^/\* ((MAINLOOP|NGLL|NLL)_C[01]) start \*/', l)
        if m:
            copy = m.group(1); first_w = True; out.append(l)
            if copy.startswith('MAINLOOP'): out += dtv(1 - PAR[copy])
            if copy.startswith('NGLL'): out += dtv(1 - PAR[copy])
            continue
        if agr(l): n['agr'] += 1; continue
        if first_w and l.startswith('s_waitcnt lgkmcnt(0)'):
            w = 0 if copy.startswith('NLL') else 10
            out.append(f's_waitcnt vmcnt({w}) lgkmcnt(0)              // DTV(j) landed'); first_w = False; n['w'] += 1; continue
        if copy and copy.startswith('NGLL') and l.startswith('s_waitcnt vmcnt(0)'):
            out.append('s_waitcnt vmcnt(4)                           // DTV: all but DTV(n-1)'); continue
    if ard.match(l): n['ard'] += 1; continue
    mm = mf.match(l)
    if mm and copy:
        a = int(mm.group(2)); assert a in (20, 28), l
        r = R[PAR[copy]] + (0 if a == 20 else 8)
        out.append(f'{mm.group(1)}v[{r}:{r + 7}]{mm.group(4)}'); n['mfma'] += 1; continue
    if mm and not copy: raise SystemExit('MFMA in preloop?')
    out.append(l)
out += L[iEnd:]
t = '\n'.join(out)
hdr = re.search(r'\.amdhsa_accum_offset (\d+) .*\n\s*\.amdhsa_next_free_vgpr (\d+) ', t)
acc, nfv = int(hdr.group(1)), int(hdr.group(2)); nacc = nfv - acc; assert acc <= 120, acc
t = t.replace(f'.amdhsa_accum_offset {acc} ', '.amdhsa_accum_offset 156 ').replace(f'.amdhsa_next_free_vgpr {nfv} ', f'.amdhsa_next_free_vgpr {156 + nacc} ')
t = re.sub(r'\.amdhsa_next_free_sgpr \d+ ', '.amdhsa_next_free_sgpr 92 ', t)
t = re.sub(r'(\.vgpr_count:\s+)\d+', lambda m: m.group(1) + str(156 + nacc), t); t = re.sub(r'(\.sgpr_count:\s+)\d+', r'\g<1>92', t)
open(dst, 'w').write(t)
print(dst, n)
