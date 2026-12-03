#!/usr/bin/env python3
"""N-stage LDS ring for the develop MT128x32x256 4-wave MXFP8 subtile kernel (s25600 asm prototype).

Usage: ring.py SRC.s DST.s N [P] [neg]
Base: rocm-libraries develop e20e1a01 TensileLite MT128x32x256 MI16x16 MIWaveTile [2,2] MIWaveGroup [4,1]
DTL kernels (cfg/prod.yaml PGR1 or the tuned PGR2 sweep kernel); M=25600 N=32 K=6144 (hipBLASLt dims).
Stage = the generator's 49152-byte LDS buffer (A 0..32K, B 32K..40K, MXSA 0xa000, MXSB 0xb000).
Per tile and wave: the PRELOOP global-read block verbatim (8 A + 2 B + MXSA + MXSB DTL loads = 12),
only the m0 LDS bases move to the ring stage. P (default N-1) tiles are issued before the loop; every
iteration waits for its own tile, takes one barrier (all waves' loads landed, previous tile consumed),
refills the freed stage with tile i+P, local-reads tile i and runs its 8 MFMAs.
The generated pipeline stays as dead code; control resumes at label_SkipToEnd.
neg: negative control, B scales read from the MXSA slot (wrong scales).
"""
import re, sys

src, dst, N = sys.argv[1], sys.argv[2], int(sys.argv[3])
P = int(sys.argv[4]) if len(sys.argv) > 4 and sys.argv[4].isdigit() else N - 1
NEG = 'neg' in sys.argv[4:]
assert 1 <= P <= N - 1
STAGE = 49152
assert N * STAGE <= 163840
L = open(src).read().split('\n')
idx = lambda pred, s=0: next(i for i in range(s, len(L)) if pred(L[i]))
pre = idx(lambda l: l.startswith('/* PRELOOP start */'))
skp = idx(lambda l: l.startswith('label_SkipPreloopGR:'), pre)
gr = []
for l in L[pre + 1:skp]:
    if l.startswith('/*') or 's_xor_b32 s[sgprLocalWriteBaseAddr' in l or not l.strip():
        continue
    l = (l.replace('s[sgprLocalWriteBaseAddrMXSA]', 's92').replace('s[sgprLocalWriteBaseAddrMXSB]', 's93')
          .replace('s[sgprLocalWriteBaseAddrA]', 's90').replace('s[sgprLocalWriteBaseAddrB]', 's91'))
    assert 'LocalWriteBase' not in l, l
    gr.append(l)
LPT = sum('buffer_load' in l for l in gr)
assert LPT == 12, LPT
loop = idx(lambda l: l.startswith('label_LoopBeginL:'))
c0e = idx(lambda l: l.startswith('/* MAINLOOP_C0 end */'), loop)
mf = [l for l in L[loop:c0e] if l.startswith('v_mfma')]
assert len(mf) == 8 and all('v18, v84' in l for l in mf), mf
k0 = [l for l in mf if 'op_sel_hi:[0,0]' in l]
k1 = [l for l in mf if 'op_sel_hi:[1,1]' in l]
assert len(k0) == 4 and len(k1) == 4
initc = [l for l in L[skp:skp + 40] if l.startswith('v_accvgpr_write')]
assert len(initc) == 16


def grTile():
    return (['s_add_u32 s90, s[sgprLocalWriteBaseAddrA], s88 // ring: stage bases',
             's_add_u32 s91, s[sgprLocalWriteBaseAddrB], s88',
             's_add_u32 s92, s[sgprLocalWriteBaseAddrMXSA], s88',
             's_add_u32 s93, s[sgprLocalWriteBaseAddrMXSB], s88'] + gr +
            [f's_add_u32 s88, s88, {STAGE} // ring: next write stage', f's_cmp_eq_u32 s88, {N * STAGE}',
             's_cselect_b32 s88, 0, s88'])


def body(vm, refill):
    o = [f's_waitcnt vmcnt({vm}) // tile i landed (own loads)', 's_barrier // all waves: tile i landed, tile i-1 consumed']
    if refill:
        o += ['/* refill the freed stage with tile i+P */'] + grTile()
    o += ['v_add_u32 v86, s89, v3', 'v_add_u32 v87, s89, v5', 'v_add_u32 v88, s89, v8', 'v_add_u32 v89, s89, v10',
          'v_add_u32 v90, s89, v13', 'v_add_u32 v91, s89, v16',
          'ds_read_b32 v18, v90 offset:0 // MXSA', 'ds_read_b32 v84, v91 offset:0 // MXSB',
          'ds_read_b128 v[20:23], v86 offset:0', 'ds_read_b128 v[24:27], v87 offset:0',
          'ds_read_b128 v[28:31], v86 offset:2048', 'ds_read_b128 v[32:35], v87 offset:2048',
          'ds_read_b128 v[52:55], v88 offset:0', 'ds_read_b128 v[56:59], v89 offset:0',
          'ds_read_b128 v[60:63], v88 offset:2048', 'ds_read_b128 v[64:67], v89 offset:2048',
          'ds_read_b128 v[36:39], v86 offset:16384', 'ds_read_b128 v[40:43], v87 offset:16384',
          'ds_read_b128 v[44:47], v86 offset:18432', 'ds_read_b128 v[48:51], v87 offset:18432',
          'ds_read_b128 v[68:71], v88 offset:4096', 'ds_read_b128 v[72:75], v89 offset:4096',
          'ds_read_b128 v[76:79], v88 offset:6144', 'ds_read_b128 v[80:83], v89 offset:6144',
          's_waitcnt lgkmcnt(8)'] + k0 + ['s_waitcnt lgkmcnt(0)'] + k1
    o += [f's_add_u32 s89, s89, {STAGE} // ring: next read stage', f's_cmp_eq_u32 s89, {N * STAGE}',
          's_cselect_b32 s89, 0, s89', 's_nop 7', 's_nop 7 // WAR: MFMA source reads before the next LR']
    return o


S = [f'/* ===== s25600 ring: N={N} P={P}{" NEG" if NEG else ""} ===== */'] + initc
S += ['s_cmp_eq_u32 s[sgprLoopCounterL], 0', 's_cbranch_scc1 label_SkipToEnd', 's_mov_b32 s88, 0']
if NEG:
    S += ['v_mov_b32 v16, v13 // NEG: B scales read from the MXSA slot']
for j in range(P):
    if j:
        S += [f's_cmp_le_u32 s[sgprLoopCounterL], {j}', 's_cbranch_scc1 label_R_PrologueDone']
    S += [f'/* prologue tile {j} */'] + grTile()
S += ['label_R_PrologueDone:', 's_mov_b32 s89, 0']
for r in range(1, P + 1):
    S += [f's_cmp_eq_u32 s[sgprLoopCounterL], {r}', f's_cbranch_scc1 label_R_D{r}']
S += [f's_sub_u32 s94, s[sgprLoopCounterL], {P} // steady iterations (issue tile i+P)']
S += ['label_R_Main:'] + body((P - 1) * LPT, True)
S += ['s_sub_u32 s94, s94, 1', 's_cmp_eq_u32 s94, 0', 's_cbranch_scc0 label_R_Main', f's_branch label_R_D{P}']
for r in range(P, 0, -1):
    S += [f'label_R_D{r}:'] + body((r - 1) * LPT, False)
S += ['s_branch label_SkipToEnd', '/* ===== end s25600 ring ===== */']
ins = idx(lambda l: 'K < DepthU? skip prefetch GR to initC' in l)
L[ins:ins] = S
txt = '\n'.join(L)
lds = N * STAGE
txt, a = re.subn(r'(\.amdhsa_group_segment_fixed_size )\d+', rf'\g<1>{lds}', txt)
txt, b = re.subn(r'(\.group_segment_fixed_size:\s+)\d+', rf'\g<1>{lds}', txt)
assert a == b == 1
open(dst, 'w').write(txt)
print(f'{dst}: ring N={N} P={P}{" NEG" if NEG else ""} lds={lds}, {len(S)} lines')
