#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""n512c: re-emitted K loop for chain B (MT64x48x256, 4 waves, preshuffled weights to registers), hand-written assembly.

usage: emit512.py SRC.s DST.s [S=3] [D=2] [ORDER=fly|bfirst] [WSPLIT=0|2]

Problem (hipBLASLt descriptor): M=1152 weights (A, preshuffled COL16_4R16, straight to registers), N=512 tokens (B, LDS-DMA
through an LDS ring), K=5120 = 20 K tiles of 256. Wave w owns weight rows 16w..16w+15 of the 64-row tile and all 48 tokens
of the tile: 6 MFMA 16x16x128 per K tile (2 K steps x 3 token blocks), acc a[4j:4j+3].

SRC: route512's final r6-sps.s (specialized prologue, W(0), W(1) issued at kernel entry from the preloaded kernel
arguments, whole-K scale panels, LDS-staged lean store). The code between '/* PRELOOP start */' and 'label_SkipToEnd:' is
replaced by a fully unrolled loop (20 K tiles, every vmcnt from a simulation of the issue order); the scale panels are
moved above the activation stages.

Activation (B) loads: 3 LDS-DMA dwordx4 per wave per K tile, no ghost rows (the generated kernel issues 4, 16 of 64 rows out
of range). Load i of wave w covers q = w + 4i: K half h = q // 6, 8-row block rb = q % 6; LDS (stage base + h*KH1 + rb*1024
+ lane*16) keeps the generated layout (row pitch 128 B per K half, 16-byte chunk p of row r holds global chunk
p ^ s(r), s(r) = (r>>1 & 1)<<2 | (r>>3 & 1)<<1), so the generated LDS read offsets v8/v10 are reused.

Pipeline (one barrier per K tile; LDS reads of tile t+1 during tile t into the other register set):
  iteration t:  s_waitcnt vmcnt(B(t+1) landed) lgkmcnt(0)     (RB(t) in registers, every wave done reading stage t%S)
                v_perm scale realign of tile t
                s_barrier
                ORDER: sequence of W (W(t+D) -> WB[(t+D)%NW]), L (ds_read tile t+1 -> RB[(t+1)%2]), B (B(t+S) -> stage t%S),
                M / N (K-step 0 / 1 MFMAs, appended if absent), X (second half of the W refill with WSPLIT=2);
                old: permutation of W (W(t+D) -> WB[(t+D)%NW]), L (ds_read tile t+1 -> RB[(t+1)%2]), B (B(t+S) -> stage t%S);
                WLB = FlyDSL's step order (fly), BWL = B copies first (bfirst)
                s_waitcnt vmcnt(W(t) landed)
                6 MFMA of tile t   (WSPLIT=2: half of the W refill after the K-step-0 MFMAs, FlyDSL load-spread)
  S = activation LDS stages (B loaded S tiles ahead of its MFMAs), D = weight register lookahead, NW = D+1 buffers.
After the last MFMA: branch to the lean store (label_R512_Lean).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
S = int(opt.get('S', 3)); D = int(opt.get('D', 2)); ORDER = opt.get('ORDER', 'WLB'); WSPLIT = int(opt.get('WSPLIT', 0))
NT = 20
F = int(opt.get('F', S)); C = int(opt.get('C', 1))   # B tiles issued before the loop; B tiles per iteration while catching up
assert 1 <= F <= S and C >= 1
assert 2 <= D <= 6 and S >= 2
NW = D + 1
KH1 = 6144; STG = 12288                     # K-half-1 region offset, stage size
PA = STG * S; PB = PA + 10240               # scale panels (MXSA, MXSB), 10 KB each
HI = 32768                                  # stages at or above HI (2 HI) are read through v5/v6 (v7/v12) = v8/v10 + HI (2 HI)
assert PB + 10240 <= 160 * 1024
LDS_SIZE = PB + 10240 if 'SMALLLDS' in opt else max(PB + 10240, 122880)   # default: one workgroup per CU, as r6-sps
WB = [120, 136, 152, 168, 188, 204, 220][:NW]   # beyond 4 buffers: accum_offset raised above v235
RB = [20, 68]                               # 48 VGPRs each: [kh][j] -> 8 VGPRs (v8-read 4, v10-read 4)
SA = [18, 19]; SB = [(116, 117), (118, 119)]
VB = [1, 2, 3]                              # per-lane B global offsets
SM = [92, 93, 94]                           # per-wave LDS offsets of the 3 B loads within a stage

ops = []          # VMEM issue order: tags
out = []


def E(s):
    out.append(s)


def vm(tag):
    ops.append(tag)


def wait_for(tags, lgk=None, note=''):
    """s_waitcnt so that every op with a tag in `tags` has landed (in-order vmcnt)."""
    idx = [i for i, t in enumerate(ops) if t in tags]
    assert idx, (tags, note)
    n = min(len(ops) - 1 - max(idx), 63)
    w = f'vmcnt({n})' + (f' lgkmcnt({lgk})' if lgk is not None else '')
    E(f's_waitcnt {w}    // {note}')


def w_loads(t, parts=(0, 1, 2, 3)):
    b = WB[t % NW]
    for h in parts:
        E(f'buffer_load_dwordx4 v[{b + 4 * h}:{b + 4 * h + 3}], v184, s[84:87], 0 offen offset:{1024 * h}   // W({t}) part {h}')
        vm(('W', t))
    if parts[-1] == 3 and not (int(opt.get('DGW', 0)) and t >= D):   # rotgap diagnostic DGW=1: in-loop W loads re-read W(D-1)
        E('s_add_u32 s84, s84, 4096'); E('s_addc_u32 s85, s85, 0')


BINT = int(opt.get('BINT', 0)); LDSOFF = int(opt.get('LDSOFF', 1))


def b_group(ts):
    """rotgap BINT=1: tiles ts (consecutive) issued load slot by load slot, so each row's consecutive K slices are adjacent
    requests; tile j of the group via the instruction offset 256*j (the SRD bound follows the base: SRDB). LDSOFF=1: the
    instruction offset also moves the LDS destination, so M0 is lowered by it."""
    for i in range(3):
        for j, t in enumerate(ts):
            st = (t % S) * STG - (256 * j if LDSOFF else 0)
            E(f's_add_u32 m0, s{SM[i]}, {st & 0xffffffff:#x}'); E('s_nop 0')
            E(f'buffer_load_dwordx4 v{VB[i]}, s[60:63], 0 offen offset:{256 * j} lds   // B({t}) load {i} -> stage {t % S}')
            vm(('B', t))
    n = 256 * len(ts)
    E(f's_add_u32 s60, s60, {n}'); E('s_addc_u32 s61, s61, 0'); E(f's_sub_u32 s62, s62, {n}   // SRD bound follows the base')


def b_loads(t):
    if BINT: return b_group([t])
    st = (t % S) * STG
    for i in range(3):
        E(f's_add_u32 m0, s{SM[i]}, {st}'); E('s_nop 0')
        E(f'buffer_load_dwordx4 v{VB[i]}, s[60:63], 0 offen lds   // B({t}) load {i} -> stage {t % S}')
        vm(('B', t))
    dgb = int(opt.get('DGB', 0))   # rotgap diagnostic (wrong output): 1 = in-loop B loads re-read the last fill tile, 2 = all B loads read K tile 0
    if dgb == 2 or (dgb == 1 and t >= F - 1): return
    E(f's_add_u32 s60, s60, {2048 if "DGASEQ" in opt else 256}'); E('s_addc_u32 s61, s61, 0')


def lds_reads(t):
    st = (t % S) * STG; r = RB[t % 2]
    for kh in range(2):
        for j in range(3):
            o = st + kh * KH1 + j * 2048; d = r + 24 * kh + 8 * j
            hb = st // HI
            a0, a1 = [('v8', 'v10'), ('v5', 'v6'), ('v7', 'v12'), ('v4', 'v15')][hb]
            o -= hb * HI
            if WIDE:
                o = st - hb * HI + 4096 * j
                if kh: a0, a1 = f'v{188 + 2 * hb}', f'v{189 + 2 * hb}'
            assert o + 16 <= 65535
            E(f'ds_read_b128 v[{d}:{d + 3}], {a0} offset:{o}     // RB({t}) kh{kh} j{j}')
            E(f'ds_read_b128 v[{d + 4}:{d + 7}], {a1} offset:{o}')
    if CS:
        E(f'ds_read_u8 v{SA[t % 2]}, v13 offset:{8 * t + 4 * NEG}     // MXSA({t}) K half 0 (compact)')
        E(f'ds_read_u8 v{SA2[t % 2]}, v13 offset:{8 * t + 4 - 4 * NEG}     // MXSA({t}) K half 1 (compact)')
    else:
        E(f'ds_read_b32 v{SA[t % 2]}, v13 offset:{512 * t}     // MXSA({t})')
    E(f'ds_read_b32 v{SB[t % 2][0]}, v16 offset:{512 * t}     // MXSB({t}) group 0')
    E(f'ds_read_b32 v{SB[t % 2][1]}, v16 offset:{512 * t + 256}     // MXSB({t}) group 1')


def perm(t):
    b0, b1 = SB[t % 2]
    E(f'v_perm_b32 v{b0}, v{b1}, v{b0}, s82     // tile48 scale realign ({t})')
    E(f'v_perm_b32 v{b1}, v{b1}, v{b1}, s83')


CS = int(opt.get('CS', 0))   # widerow AIHPBLAS-5999-compact-scales (bind layout pc): the tile's two 160-B weight-scale rows by one dword
# LDS-DMA per wave (wave w: group w/2 -> PA + 256 (w/2)) instead of the expanded MXSA panel; per K tile two ds_read_u8 (K halves -> v18/19, v196/197),
# A scale byte 0 (op_sel / op_sel_hi A = 0); build512.sh skips align_scale.py
SA2 = [196, 197]
NEG = int(opt.get('NEG', 0))


def mfma(t, kh, j):
    w = WB[t % NW] + 8 * kh; b = RB[t % 2] + 24 * kh + 8 * j
    sb = SB[t % 2][0] if j < 2 else SB[t % 2][1]
    osel = 1 if j == 1 else 0
    E(f'v_mfma_scale_f32_16x16x128_f8f6f4 acc[{4 * j}:{4 * j + 3}], v[{w}:{w + 7}], v[{b}:{b + 7}], acc[{4 * j}:{4 * j + 3}], '
      f'v{(SA[t % 2], SA2[t % 2])[kh] if CS else SA[t % 2]}, v{sb} op_sel:[0,{osel}] op_sel_hi:[{0 if CS else kh},{kh}] cbsz:0 blgp:0   // tile {t} kh{kh} j{j}')


# ------------------------------------------------------------------ setup (after the scale panel loads)
setup = '''/* n512c: B load setup (3 LDS-DMA loads per wave per K tile, no ghost rows) */
v_readfirstlane_b32 s88, v0
s_lshr_b32 s88, s88, 6                 // wave w
v_and_b32 v185, 63, v0                 // lane l
v_lshrrev_b32 v186, 3, v185            // l >> 3: row within the 8-row block
v_and_b32 v187, 7, v185                // p
v_bfe_u32 v185, v185, 4, 1
v_lshlrev_b32 v185, 2, v185
v_xor_b32 v187, v187, v185             // p ^ (r>>1 & 1)<<2
'''
QMAP = opt.get('QMAP', 'half')   # rotgap: B load -> (K half h, 8-row block rb) assignment
WIDE = int(opt.get('WIDE', 0))   # widerow wide-row-activation-copies: copy i of wave w = rows 4G..4G+3 (G = w + 4i) x the whole 256-B K tile,
# row pitch 256 B, 16-B chunk c of row r at slot c ^ (r % 16); read bases v8/v10 (+HI: v5/v6, v7/v12, v4/v15) for K half 0 and
# v[188 + 2hb + r] for K half 1 (accum_offset raised to 196); B lane offsets v1..v3 = rows 4w + l/16 (+16 i), M0 s92..s94 = 1024 (w + 4i)
assert not WIDE or (NW <= 4 and 'DGASEQ' not in opt and not BINT)
WSETUP = ''
if WIDE:
    WSETUP += '''v_and_b32 v185, 63, v0
v_lshrrev_b32 v186, 4, v185            // q = l/16
v_and_b32 v187, 15, v185               // p = l%16
v_lshlrev_b32 v185, 8, v187            // 256 p
'''
    for kh in range(2):
        for r in range(2):
            d = (8, 10)[r] if kh == 0 else 188 + r
            WSETUP += f'''v_add_u32 v1, {8 * kh + 4 * r}, v186
v_xor_b32 v1, v1, v187
v_lshl_add_u32 v{d}, v1, 4, v185       // 256 p + 16 ((8kh + 4r + q) ^ p), kh{kh} r{r}
'''
    for hb in range(1, 4):
        for r in range(2):
            WSETUP += f'v_add_u32 v{188 + 2 * hb + r}, {hb * HI}, v{188 + r}\n'
    WSETUP += '''v_lshl_add_u32 v186, s88, 2, v186      // r16 = 4w + l/16
v_xor_b32 v185, v187, v186
v_lshlrev_b32 v185, 4, v185            // 16 (p ^ r16)
v_mul_lo_u32 v1, v186, s19             // r16 * K
v_add_u32 v1, v1, v185
v_add_u32 v2, 0x14000, v1              // + 16 rows (K = 5120)
v_add_u32 v3, 0x14000, v2
s_lshl_b32 s92, s88, 10                // M0 offsets 1024 (w + 4i)
s_add_u32 s93, s92, 4096
s_add_u32 s94, s92, 8192
'''
for i in ([] if WIDE else range(3)):
    if QMAP == 'half':      # n512c: q = w + 4i, h = q // 6, rb = q % 6 (one K half per round of 4 loads)
        setup += f'''s_add_u32 s89, s88, {4 * i}               // q = w + 4i
s_cmp_ge_u32 s89, 6
s_cselect_b32 s90, 1, 0                // h
s_cselect_b32 s91, 6, 0
s_sub_u32 s89, s89, s91                // rb
'''
    elif QMAP == 'pair':    # rotgap: q = w + 4i, h = q & 1, rb = q >> 1 (each round: 16 rows x whole 256-byte K slice)
        setup += f'''s_add_u32 s89, s88, {4 * i}               // q = w + 4i
s_and_b32 s90, s89, 1                  // h
s_lshr_b32 s89, s89, 1                 // rb
'''
    elif QMAP == 'wpair':   # rotgap: wave w loads 0, 1 = rows block w, both K halves; load 2 = block 4 + w/2, half w&1
        setup += (f'''s_mov_b32 s89, s88                     // rb = w
s_mov_b32 s90, {i}                     // h
''' if i < 2 else '''s_and_b32 s90, s88, 1                  // h = w & 1
s_lshr_b32 s89, s88, 1
s_add_u32 s89, s89, 4                  // rb = 4 + w / 2
''')
    setup += f'''s_mul_i32 s91, s90, {KH1}
s_lshl_b32 s{SM[i]}, s89, 10
s_add_u32 s{SM[i]}, s{SM[i]}, s91        // h*KH1 + rb*1024
s_and_b32 s91, s89, 1
s_lshl_b32 s91, s91, 1
v_xor_b32 v185, s91, v187
v_lshlrev_b32 v185, 4, v185            // 16 * (p ^ s(r))
s_lshl_b32 s91, s89, 3
v_add_u32 v{VB[i]}, s91, v186            // r = 8 rb + (l >> 3)
v_mul_lo_u32 v{VB[i]}, v{VB[i]}, s19      // r * K
s_lshl_b32 s91, s90, 7
v_add3_u32 v{VB[i]}, v{VB[i]}, v185, s91   // + h*128 + chunk
'''
if 'DGASEQ' in opt:   # widerow diagnostic (wrong output): (block, t, h) reads 1 KB piece 2t+h of the contiguous 8-row block (same unique bytes)
    for i in range(3):
        setup += f'v_readfirstlane_b32 s91, v{VB[i]}\ns_nop 4\ns_bfe_u32 s90, s91, 0x10007\ns_lshl_b32 s90, s90, 10\ns_and_b32 s91, s91, 0xfffffc00\ns_add_u32 s91, s91, s90\nv_and_b32 v185, 63, v0\nv_lshl_add_u32 v{VB[i]}, v185, 4, s91\n'
if WIDE:
    setup += WSETUP
else:
    setup += 'v_subrev_u32 v8, 0x4000, v8        // B LDS read offsets relative to the stage base\n'
    setup += 'v_subrev_u32 v10, 0x4000, v10\n'
setup += f'v_add_u32 v5, {HI}, v8\nv_add_u32 v6, {HI}, v10\nv_add_u32 v7, {2 * HI}, v8\nv_add_u32 v12, {2 * HI}, v10\nv_add_u32 v4, {3 * HI}, v8\nv_add_u32 v15, {3 * HI}, v10\n'

# ------------------------------------------------------------------ EPI=1: lean store with addresses computed under the
# last tile's MFMAs (no s_nop 15 x2), alpha == 1 fast path (ALPHA1=1: runtime guard, falls back to the alpha multiply),
# first staging barrier dropped (the staging area [0, 12 KB) = stage 0 was last read for tile <= 18), STNT=1: nt stores.
EPI_PRE = '''/* n512c lean store: addresses under the last MFMAs */
v_and_b32 v40, 63, v0
v_lshrrev_b32 v41, 6, v0
v_lshlrev_b32 v41, 5, v41                 // 2 * 16w
v_lshrrev_b32 v42, 4, v40
v_lshlrev_b32 v42, 3, v42                 // 2 * 4g
v_and_b32 v43, 15, v40
v_mul_u32_u24 v43, 144, v43
v_add3_u32 v44, v43, v41, v42             // LDS staging write address (token l%16, row 16w+4g)
v_lshrrev_b32 v45, 3, v0                  // token j = c / 8
v_and_b32 v46, 7, v0
v_lshlrev_b32 v46, 4, v46                 // 16 * part
v_mul_u32_u24 v47, 144, v45
v_add_u32 v47, v47, v46                   // LDS chunk address
s_mul_i32 s76, s3, 48
v_add_u32 v48, s76, v45
v_mul_lo_u32 v48, v48, s42
s_lshl_b32 s76, s2, 6
v_add_u32 v48, s76, v48
v_lshlrev_b32 v48, 1, v48
v_add_u32 v48, v48, v46                   // D byte offset of the chunk
s_lshl_b32 s77, s42, 6
v_add_u32 v49, s77, v48                   // chunk c + 256 (token + 32)
s_mov_b64 s[72:73], s[38:39]
s_mul_i32 s74, s17, s42
s_lshl_b32 s74, s74, 1                    // D bytes, rows >= N dropped
s_mov_b32 s75, Srd127_96
s_nop 15'''
W1AT = int(opt.get('W1AT', -1))   # -1: W(1) at kernel entry (route512); k >= 0: W(1) issued after the fill's B(k)
ops.extend([('W', 0)] * 4 + ([('W', 1)] * 4 if W1AT < 0 else []) + [('P',)] * 6)   # issued before this point (entry, panels)
E('/* PRELOOP start */')
E(setup.rstrip())
for k in range(12):
    E(f'v_accvgpr_write acc{k}, 0')
WP = opt.get('WP', 'pre')                # prologue weight tiles 2..D-1 before (pre) or after (post) the B fill
if WP == 'pre' and W1AT < 0:
    for t in range(2, D): w_loads(t)
if BINT and int(opt.get('BPAIR', 1)) > 1 and W1AT < 0:
    bp_ = int(opt.get('BPAIR', 1))
    for g0 in range(0, F, bp_): b_group(list(range(g0, min(F, g0 + bp_))))
for t in ([] if (BINT and int(opt.get('BPAIR', 1)) > 1 and W1AT < 0) else range(F)):
    b_loads(t)
    if t == W1AT:        # the W SRD advances in tile order: W(1) .. W(D-1) together
        for u in range(1, D): w_loads(u)
if WP == 'post' and W1AT < 0:
    for t in range(2, D): w_loads(t)
nextb = F
wait_for({('B', 0)}, note='B(0) and the scale panels landed')
E('s_barrier')
lds_reads(0)
for t in range(NT):
    if t + 1 < NT:
        wait_for({('B', t + 1)}, lgk=0, note=f'iter {t}: B({t + 1}) landed, RB({t}) read')
    else:
        E('s_waitcnt lgkmcnt(0)')
    perm(t)
    if t + 1 < NT:
        E('s_barrier')
    wt = t + D < NT; bt = t + S < NT
    first = (0, 1) if WSPLIT == 2 else (0, 1, 2, 3)
    seq = {'fly': 'WLB', 'bfirst': 'BWL'}.get(ORDER, ORDER)
    if 'M' not in seq: seq += 'M'
    if 'N' not in seq: seq += 'N'
    if WSPLIT == 2 and 'X' not in seq: seq = seq.replace('N', 'XN')
    waited = False
    for c in seq:
        if c == 'W' and wt: w_loads(t + D, first)
        if c == 'X' and wt: w_loads(t + D, (2, 3))
        if c == 'L' and t + 1 < NT: lds_reads(t + 1)
        if c == 'B':
            BP = int(opt.get('BPAIR', 1))   # rotgap: B loads in groups of BP K tiles every BP iterations (row-contiguous 256*BP B)
            if BP > 1:
                if t % BP == 0:
                    grp = []
                    for _ in range(BP):
                        if nextb < NT and nextb <= t + S:
                            grp.append(nextb); nextb += 1
                    if grp and BINT: b_group(grp)
                    else:
                        for g_ in grp: b_loads(g_)
                elif nextb < NT and nextb + BP - 1 < t + 1:   # never fall behind the ring
                    b_loads(nextb); nextb += 1
                continue
            for _ in range(C if nextb < t + S else 1):
                if nextb < NT and nextb <= t + S:
                    b_loads(nextb); nextb += 1
        if c in 'MN' and not waited:
            wait_for({('W', t)}, note=f'W({t}) landed'); waited = True
            if t + 1 == NT:
                E('s_nop 2                  // VALU (scale realign) -> MFMA scale operand')
        if c == 'M':
            for j in range(3): mfma(t, 0, j)
        if c == 'N':
            for j in range(3): mfma(t, 1, j)
EPI = int(opt.get('EPI', 0)); ALPHA1 = int(opt.get('ALPHA1', 0)); STNT = int(opt.get('STNT', 0))
if EPI:
    E(EPI_PRE)
    E('s_branch label_N512_Lean')
else:
    E('s_branch label_R512_Lean')
loop = '\n'.join(out) + '\n'

s = open(src).read()
if W1AT >= 0:
    w1 = '''/* DTV A -> v[136:151] */
buffer_load_dwordx4 v[136:139], v184, s[84:87], 0 offen offset:0
buffer_load_dwordx4 v[140:143], v184, s[84:87], 0 offen offset:1024
buffer_load_dwordx4 v[144:147], v184, s[84:87], 0 offen offset:2048
buffer_load_dwordx4 v[148:151], v184, s[84:87], 0 offen offset:3072
s_add_u32 s84, s84, 4096
s_addc_u32 s85, s85, 0
'''
    i = s.index(w1); assert i < s.index('/* route512 specialized prologue')
    s = s[:i] + '/* n512c: W(1) moved after the fill B(%d) */\n' % W1AT + s[i + len(w1):]
# scale panels above the activation stages
s = s.replace('s_mov_b32 m0, s91\ns_nop 0\nbuffer_load_dwordx4 v185, s[92:95], s90 offen offset:0 lds',
              f's_add_u32 m0, s91, {PA}\ns_nop 0\nbuffer_load_dwordx4 v185, s[92:95], s90 offen offset:0 lds')
assert s.count(f's_add_u32 m0, s91, {PA}') == 3
s = s.replace('s_add_u32 m0, s91, 40960\n', f's_add_u32 m0, s91, {PB}\n')
assert s.count(f's_add_u32 m0, s91, {PB}') == 3
s = s.replace('v_add_u32 v13, 0xffff8000, v13      // MXSA LR -> panel',
              f'v_add_u32 v13, {PA - 0x8000}, v13      // n512c: MXSA LR -> panel at {PA}')
s = s.replace('v_add_u32 v16, 0x1000, v16          // MXSB LR -> panel (0x9000 -> 40960)',
              f'v_add_u32 v16, {PB - 0x9000}, v16          // n512c: MXSB LR -> panel at {PB}')
assert f'panel at {PA}' in s and f'panel at {PB}' in s
# uniform panel loads: groups q >= 10 (waves 2, 3, third load) re-load group q - 4 (same bytes, same LDS address)
old = 's_add_u32 s89, s88, 8\ns_cmp_lt_u32 s89, 10\ns_cbranch_scc0 label_R512_PreSkip2\n'
assert old in s
s = s.replace(old, 's_add_u32 s89, s88, 8\ns_cmp_lt_u32 s89, 10\ns_cselect_b32 s90, 0, 4\ns_sub_u32 s89, s89, s90   // n512c: q >= 10 -> q - 4\n')
if BINT:
    assert s.count('s_add_u32 s62, s88, 256\n') == 1
    s = s.replace('s_add_u32 s62, s88, 256\n', 's_add_u32 s62, s88, s19   // rotgap BINT: B SRD bound = rows * K, follows the base\n')
if CS:
    ld = f's_add_u32 m0, s91, {PA}\ns_nop 0\nbuffer_load_dwordx4 v185, s[92:95], s90 offen offset:0 lds\n'
    assert s.count(ld) == 3
    s = s.replace(ld, '')
    lab = 'label_R512_PreSkip2:\n'
    assert s.count(lab) == 1
    s = s.replace(lab, lab + f'''s_mul_i32 s92, s2, 320                 // compact weight scales: tile's 2 groups x 160 B
s_add_u32 s92, s22, s92
s_addc_u32 s93, s23, 0
s_mov_b32 s94, 320
s_lshr_b32 s89, s88, 1
s_lshl_b32 s91, s89, 8                 // LDS PA + 256 (w/2)
s_mul_i32 s90, s89, 160                // group w/2 row
v_and_b32 v185, 63, v0
v_lshlrev_b32 v185, 2, v185
s_add_u32 m0, s91, {PA}
s_nop 0
buffer_load_dword v185, s[92:95], s90 offen offset:0 lds   // SA compact rows
''')
    old_ = f'v_add_u32 v13, {PA - 0x8000}, v13      // n512c: MXSA LR -> panel at {PA}'
    assert s.count(old_) == 1
    s = s.replace(old_, f'v_bfe_u32 v13, v0, 4, 2\nv_add_u32 v13, s91, v13\nv_add_u32 v13, {PA}, v13      // n512c compact: SA read PA + 256 (w/2) + l/16')
a = s.index('/* PRELOOP start */'); b = s.index('label_SkipToEnd:\ns_branch label_R512_Lean')
s = s[:a] + loop + s[b:]
if EPI:
    nt = ' nt' if STNT else ''
    body = ['label_N512_Lean:']
    body += [f'v_accvgpr_read_b32 v{20 + k}, acc{k}' for k in range(12)]
    def conv(alpha):
        o = []
        for j in range(3):
            b = 20 + 4 * j
            if alpha:
                o += [f'v_pk_mul_f32 v[{b}:{b + 1}], s[36:37], v[{b}:{b + 1}] op_sel_hi:[0,1,1]',
                      f'v_pk_mul_f32 v[{b + 2}:{b + 3}], s[36:37], v[{b + 2}:{b + 3}] op_sel_hi:[0,1,1]']
            o += [f'v_pk_add_f32 v[{b}:{b + 1}], v[{b}:{b + 1}], 0', f'v_pk_add_f32 v[{b + 2}:{b + 3}], v[{b + 2}:{b + 3}], 0',
                  f'v_cvt_pk_bf16_f32 v{32 + 2 * j}, v{b}, v{b + 1}', f'v_cvt_pk_bf16_f32 v{33 + 2 * j}, v{b + 2}, v{b + 3}']
        return o
    if ALPHA1:
        body += ['s_cmp_eq_u32 s36, 0x3f800000', 's_cbranch_scc0 label_N512_Alpha'] + conv(False) + ['s_branch label_N512_Stage', 'label_N512_Alpha:'] + conv(True) + ['label_N512_Stage:']
    else:
        body += conv(True)
    if 'BAR1' in opt: body += ['s_barrier']
    body += ['ds_write_b64 v44, v[32:33] offset:0', 'ds_write_b64 v44, v[34:35] offset:2304', 'ds_write_b64 v44, v[36:37] offset:4608',
             's_waitcnt lgkmcnt(0)', 's_barrier',
             'ds_read_b128 v[52:55], v47', 'ds_read_b128 v[56:59], v47 offset:4608',
             's_waitcnt lgkmcnt(1)', f'buffer_store_dwordx4 v[52:55], v48, s[72:75], 0 offen offset:0{nt}',
             's_waitcnt lgkmcnt(0)', 'v_cmp_gt_u32 vcc, 128, v0', 's_and_saveexec_b64 s[76:77], vcc',
             f'buffer_store_dwordx4 v[56:59], v49, s[72:75], 0 offen offset:0{nt}', 's_mov_b64 exec, -1', 's_endpgm']
    i = s.index('label_R512_Lean:')
    s = s[:i] + '\n'.join(body) + '\n' + s[i:]
elif STNT:
    i = s.index('label_R512_Lean:'); j = s.index('s_endpgm', i)
    s = s[:i] + s[i:j].replace('offen offset:0\n', 'offen offset:0 nt\n') + s[j:]
if NW > 4 or WIDE or CS:
    acc_off = max(200 if CS else 196, (WB[-1] + 16 + 3) // 4 * 4)
    s = re.sub(r'\.amdhsa_accum_offset \d+', f'.amdhsa_accum_offset {acc_off}', s)
    s = re.sub(r'\.amdhsa_next_free_vgpr \d+', f'.amdhsa_next_free_vgpr {acc_off + 12}', s)
    s = re.sub(r'\.vgpr_count:\s+\d+', f'.vgpr_count:                 {acc_off + 12}', s)
s = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS_SIZE}', s)
s = re.sub(r'\.group_segment_fixed_size:\s+\d+', f'.group_segment_fixed_size:   {LDS_SIZE}', s)
open(dst, 'w').write(s)
print(f'{dst}: S={S} D={D} ORDER={ORDER} WSPLIT={WSPLIT} LDS={LDS_SIZE} vmem ops={len(ops)}')
