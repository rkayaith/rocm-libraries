#!/usr/bin/env python3
"""tile48 port of close512 patch_dtv44d.py (4-buffer DTV preshuffled weights).

tile48 changes: SRC is a t48 kernel (t48-ng.s); temp s80 -> s91; register header generalized
(t48: accum offset 96 -> 188, 12 AGPRs; sgprs 84 -> 92). Unchanged otherwise.

Original docstring (close512, f44):

usage: patch_dtv44d.py SRC.s DST.s      SRC: f44.s (or f44 + epilogue patches; main loop untouched)
Same weight load as patch_dtv44.py (4 coalesced 1 KB dwordx4 per wave per DU256 iteration from
COL16_4R16 weights), but iteration j+3 is issued at the start of iteration j into buffer
(j+3)%4 (v[120:183]); the main loop is unrolled to 4 copies (C0 C1 C0 C1, LDS parity kept) with
one NGLL/NLL exit pair per copy so every copy reads its own buffer. Preloop issues DTV(0..2)
before its vmcnt(0); 4 dummy dword loads keep the per-iteration vmcnt stream of the generated
schedule (10 ops/iteration), so the k0 wait is vmcnt(30) (DTV(j) issued three iterations back)
and every generated wait stays exact. NGLL waits vmcnt(26) for DTV(n-2); NLL vmcnt(0).
The DTV SRD limit is the tile's 64*K bytes (the surplus DTV(n) of the last copy reads 0).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
DIST = int(sys.argv[3]) if len(sys.argv) > 3 else 3
END = 'end' in sys.argv[4:]   # issue DTV after the iteration's B/scale loads (decouples B waits)
L = open(src).read().split('\n')
NB, R0 = 4, 120
R = {b: R0 + 16 * b for b in range(NB)}
VO, VD = 184, 185

def dtv(buf):
    r = R[buf]
    return [f'/* DTV A -> v[{r}:{r + 15}] */'] + \
           [f'buffer_load_dwordx4 v[{r + 4 * q}:{r + 4 * q + 3}], v{VO}, s[84:87], 0 offen offset:{1024 * q}' for q in range(4)] + \
           ['s_add_u32 s84, s84, 4096', 's_addc_u32 s85, s85, 0']

dummy = ['/* DTV vmcnt padding: 4 loads stand in for the generated iteration-1 A loads */'] + \
        [f'buffer_load_dword v{VD}, v{VO}, s[84:87], 0 offen offset:0'] * 4
setup = ['/* DTV setup: SRD copy (iteration 0, limit 64*K) and lane offset */',
         's_mov_b64 s[84:85], s[sgprSrdA:sgprSrdA+1]', 's_lshl_b32 s86, s[sgprStrideA0I], 6', 's_mov_b32 s87, s[sgprSrdA+3]',
         f'v_lshrrev_b32 v{VO}, 6, v[vgprSerial]', 's_lshl_b32 s91, s[sgprStrideA0I], 4   // 16*K per wave rowgroup',
         f'v_mul_lo_u32 v{VO}, s91, v{VO}', f'v_and_b32 v{VD}, 63, v[vgprSerial]', 'v_lshrrev_b32 v186, 4, v185',
         'v_lshlrev_b32 v186, 8, v186', f'v_and_b32 v{VD}, 15, v{VD}', f'v_lshlrev_b32 v{VD}, 4, v{VD}',
         f'v_add3_u32 v{VO}, v{VO}, v{VD}, v186                // w*16K + 256*g + 16*row']
agr = lambda l: l.startswith('buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3]') or l.startswith('buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3]')
ard = re.compile(r'^ds_read_b128 v\[(20|24|28|32):\d+\], v[35] offset')
mf = re.compile(r'^(v_mfma_scale_f32_16x16x128_f8f6f4 acc\[\d+:\d+\], )v\[(\d+):(\d+)\](, .*)$')

def body(lines, buf, kind, issue):
    """Rewrite one copy: A loads/reads removed, MFMA A -> buffer, waits, DTV issue at start."""
    o = []; first = True
    for l in lines:
        if re.match(r'^/\* ((MAINLOOP|NGLL|NLL)_C[01]) start \*/', l):
            o.append(l)
            if issue is not None and not END: o += dtv(issue)
            continue
        if re.match(r'^/\* MAINLOOP_C[01] end \*/', l) and issue is not None and END:
            o += dtv(issue); o.append(l); continue
        if agr(l) or ard.match(l): continue
        if first and l.startswith('s_waitcnt lgkmcnt(0)'):
            w = {'main': (10 * (DIST - 1) if END else 10 * DIST), 'ngll': (10 * (DIST - 2) if END else 10 * DIST - 4), 'nll': 0}[kind]
            o.append(f's_waitcnt vmcnt({w}) lgkmcnt(0)              // DTV(j) landed'); first = False; continue
        if END and kind == 'main' and l.startswith('s_waitcnt vmcnt(10)'):
            o.append('s_waitcnt vmcnt(14)                         // DTV end: B wait excludes the trailing DTV'); continue
        m = mf.match(l)
        if m:
            a = int(m.group(2)); assert a in (20, 28), l
            r = R[buf] + (0 if a == 20 else 8)
            o.append(f'{m.group(1)}v[{r}:{r + 7}]{m.group(4)}'); continue
        o.append(l)
    return o

iPre = L.index('/* PRELOOP start */'); iLoop = L.index('label_LoopBeginL:')
iC1 = L.index('/* MAINLOOP_C1 start */'); iSkM = L.index('label_SkipMainloop:')
iEx0 = L.index('label_ExitC0:'); iEnd = L.index('label_SkipToEnd:')
iC0 = L.index('/* MAINLOOP_C0 start */')
# preloop
out = L[:iPre]; grp = 0; placed = False
EARLY = 'early' in sys.argv[4:]   # preloop waits only for DTV(0) + iteration-0 B/S; DTV(1..d-1) stay in flight
for l in L[iPre:iLoop]:
    if l.startswith('s_waitcnt vmcnt(0)') and grp == 0:
        grp = 1; placed = False
        if EARLY and DIST > 1:
            out += sum((dtv(q) for q in range(1, DIST)), [])
            out.append(f's_waitcnt vmcnt({4 * (DIST - 1)})                // DTV(0) + iteration 0 B/S landed'); continue
    if agr(l):
        if not placed:
            out += (setup + sum((dtv(q) for q in range(1 if EARLY else DIST)), [])) if grp == 0 else ([] if END else dummy)
            placed = True
        continue
    if ard.match(l): continue
    if END and grp == 1 and l.startswith('s_cmp_le_u32 s[sgprLoopCounterL], 2'):
        out += dummy   # group 2 = steady-state iteration: dummies after its B_h1
    out.append(l)
C0 = L[iC0:iC1]; C1 = L[iC1:iSkM]; T1 = L[iSkM:iEx0]; T0 = L[iEx0:iEnd]
def split_tail(T, ng):  # -> NGLL part, NLL part
    k = next(i for i, l in enumerate(T) if l.startswith(f'/* NLL_C{ng}'))
    return T[:k], T[k:]
T1a, T1b = split_tail(T1, 1); T0a, T0b = split_tail(T0, 0)
out += L[iLoop:iC0]
out += body([l.replace('label_ExitC0', 'label_DTV_ExitA') for l in C0], 0, 'main', DIST % 4)
out += body([l.replace('s_cbranch_scc0 label_LoopBeginL', 's_cbranch_scc1 label_DTV_ExitB') for l in C1], 1, 'main', (1 + DIST) % 4)
out += body(C0, 2, 'main', (2 + DIST) % 4)                      # exits to label_ExitC0 (NGLL[3], NLL[0])
out += body(C1, 3, 'main', (3 + DIST) % 4)                      # loops back; falls through to NGLL[0], NLL[1]
out += body(T1a, 0, 'ngll', None) + body(T1b, 1, 'nll', None)
out += ['label_DTV_ExitA:'] + body([l for l in T0a if l not in ('label_ExitC0:', 'label_SkipToNLL:')], 1, 'ngll', None) + \
       body([l for l in T0b if l != 'label_SkipToNLL:'], 2, 'nll', None) + ['s_branch label_SkipToEnd']
out += ['label_DTV_ExitB:'] + body([l for l in T1a if l not in ('label_SkipMainloop:', 'label_SkipToNGLL:')], 2, 'ngll', None) + \
       body(T1b, 3, 'nll', None)
assert out[-1].startswith('s_branch label_SkipToEnd') or any('s_branch label_SkipToEnd' in x for x in T1b)
out += body(T0a, 3, 'ngll', None) + body(T0b, 0, 'nll', None)
out += L[iEnd:]
t = '\n'.join(out)
hdr = re.search(r'\.amdhsa_accum_offset (\d+) .*\n\s*\.amdhsa_next_free_vgpr (\d+) ', t)
acc, nfv = int(hdr.group(1)), int(hdr.group(2)); nacc = nfv - acc; assert acc <= 120, acc
t = t.replace(f'.amdhsa_accum_offset {acc} ', '.amdhsa_accum_offset 188 ').replace(f'.amdhsa_next_free_vgpr {nfv} ', f'.amdhsa_next_free_vgpr {188 + nacc} ')
t = re.sub(r'\.amdhsa_next_free_sgpr \d+ ', '.amdhsa_next_free_sgpr 92 ', t)
t = re.sub(r'(\.vgpr_count:\s+)\d+', lambda m: m.group(1) + str(188 + nacc), t); t = re.sub(r'(\.sgpr_count:\s+)\d+', r'\g<1>92', t)
open(dst, 'w').write(t)
print(dst, f'DTV distance {DIST} end={END}, 4 buffers; labels', len(re.findall(r'^label_DTV_Exit[AB]:', t, re.M)))
