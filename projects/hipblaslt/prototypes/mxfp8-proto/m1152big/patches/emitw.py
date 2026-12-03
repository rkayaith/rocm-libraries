#!/usr/bin/env python3
"""m1152big emitw.py: emitq.py's 288x256 tile with 8 waves (2 per SIMD, 256 registers each; FlyDSL's 8w arrangement):
wave w = (wr, wc) = (w >> 2, w & 3) owns rows 144 wr .. +143 (9 row blocks) and tokens 64 wc .. +63 (4 token blocks):
36 v_mfma_scale_f32_16x16x128_f8f6f4 per K tile, accumulators a[0:143], MFMA-layout token buffers a[144:207] (2), VGPRs
v0..v47 (weight ring, scales, addresses). The second wave on each SIMD issues MFMAs while the other one waits on a VMEM
issue slot, an LDS read or a barrier.
  - stage = one K tile: weights 36 KB (32 x 1 KB dwordx4 pieces + 16 x 256 B dword chunks of row blocks 16/17: per wave
    4 + 2), tokens 32 KB (32 whole-row LDS-DMA copies of 8 rows: per wave 4, group g = 8q + w); S = 2 stages (136 KB);
  - barriers B1 (K tile start: copies of t+1 into the stage of t-1) and B2 (block B2: copies of t+1 landed; token reads
    of t+1 into the second buffer; weight reads cross into t+1);
  - scales: per K-tile pair 5 weight-group (wr = 1 mid 32-row group: in-place v_perm_b32) + 2 token-group dwords;
  - map: XCD x = wg % 8 owns token tiles x * NT/8 .., row tile (wg / 8) % 4;
  - output: BF16 per wave in 2 rounds of 32 tokens through the ring, 288-byte runs per token.
usage: emitw.py TEMPLATE.s DST.s [N= R= NS= B2= MAP=lin DG...]
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
M, N, K = int(opt.get('M', 1152)), int(opt.get('N', 16384)), int(opt.get('K', 5120))
TT, RB, JB = 256, 9, 4
assert M == 1152 and N % (8 * TT) == 0 and K % 256 == 0
MT_N, NT_N, KT = M // 288, N // TT, K // 128
R = int(opt.get('R', 1)); NS = int(opt.get('NS', 3)); S = 2
GRID = MT_N * NT_N
assert NS == R + 2 and KT % 2 == 0
DG = set(x for x in ('DGNOMF', 'DGNOW', 'DGNOST') if x in opt)
WST, TST = 36864, 32768
STG = WST + TST
LDS = S * STG
assert 8 * 9216 <= LDS <= 163840
# ------------------------------------------------------------------ registers
# v0 l, v1 token copy voffset, v2 16l, v3 4l, v4..v7 token read bases (st, h), v8/v9 weight read bases (st),
# v10.. weight ring (8 NS), then scales: weight groups 5 x 2 (in place realign), token groups 2 x 2
VT = 10
VG = VT + 8 * NS
VB = VG + 10
NV = VB + 4
NV4 = -(-NV // 4) * 4
ATB = 144                                     # token buffers a[144 + 32b : +31]
assert NV4 + 208 <= 256, NV4
code = []
e = code.append


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, tag):
        self.seq.append(tag)
    def cnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(o)), default=-1)
        if last < 0 and DG:
            return 63
        assert last >= 0, 'waiting for an op that was never issued'
        return len(self.seq) - 1 - last


vm, lg = Sim(), Sim()
SEQ = [(t, i) for t in range(KT) for i in range(RB)]
FIRST = {t: RB * t for t in range(KT)}
NP = len(SEQ)


def wcopies(u):
    """weights of K tile u: dwordx4 pieces P = 8k + w (k < 4: row block P>>1, half P&1), dword chunks c = 2w + k - 4
    (k = 4, 5: row block 16 + (c>>3), 256 B part c&7); each item keeps M0 and its LDS-DMA load together"""
    out = []
    st = u % S
    for k in range(6):
        if 'DGNOW' not in DG:
            ld = (f'buffer_load_dwordx4 v2, s[12:15], s{48 + k} offen offset:0 lds' if k < 4 else
                  f'buffer_load_dword v3, s[12:15], s{48 + k} offen offset:0 lds')
            out += [(f's_add_u32 m0, s{82 + k}, {st * STG}\ns_nop 0\n{ld}   // W({u}) {k}', 'vm', ('W', u))]
    return out + [('s_add_u32 s12, s12, 2048', None, None), ('s_addc_u32 s13, s13, 0', None, None)]


def tcopies(u):
    """tokens of K tile u: groups g = 8q + w (rows 8g .. +7, q < 4)"""
    out = []
    st = u % S
    for q in range(4):
        if 'DGNOW' not in DG:
            out += [(f's_add_u32 m0, s88, {st * STG + WST + 8192 * q}\ns_nop 0\n'
                     f'buffer_load_dwordx4 v1, s[8:11], s{40 + q} offen offset:0 lds   // T({u}) copy {q}', 'vm', ('T', u))]
    return out + [('s_add_u32 s8, s8, 128', None, None), ('s_addc_u32 s9, s9, 0', None, None)]


def sc_load(pr, k):
    pp = pr % 2
    if k < 5:
        e(f'buffer_load_dword v{VG + 5 * pp + k}, v3, s[16:19], s{57 + k} offen offset:0   // SA pair {pr} g{k}')
    else:
        e(f'buffer_load_dword v{VB + 2 * pp + k - 5}, v3, s[20:23], s{57 + k - 5} offen offset:0   // SB pair {pr} g{k - 5}')
    vm.issue(('C', pr))
    if k == 6:
        e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
        e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def reads(p):
    t, i = SEQ[p]; sl = VT + 8 * (p % NS)
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{8 + t % S} offset:{2048 * i + 1024 * h}   // A({t},{i}) h{h}')
        lg.issue(('A', p))


def tok_reads(u):
    return [(f'ds_read_b128 a[{ATB + 32 * (u % 2) + 8 * j + 4 * h}:{ATB + 32 * (u % 2) + 8 * j + 4 * h + 3}], v{4 + 2 * (u % S) + h} offset:{2048 * j}   // B({u}) j{j} h{h}', 'lg', ('B', u))
            for j in range(JB) for h in range(2)]


def mfma(p, j):
    t, i = SEQ[p]; pp = (t // 2) % 2
    sl = VT + 8 * (p % NS); tb = ATB + 32 * (t % 2) + 8 * j; a = 16 * i + 4 * j
    c = '0' if t == 0 else f'a[{a}:{a + 3}]'
    if 'DGNOMF' in DG:
        return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{sl}:{sl + 7}], a[{tb}:{tb + 7}], {c}, '
      f'v{VG + 5 * pp + (i >> 1)}, v{VB + 2 * pp + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{t & 1},{t & 1}] cbsz:0 blgp:0')


def perms(pr):
    pp = pr % 2
    for d in range(5):
        e(f'v_perm_b32 v{VG + 5 * pp + d}, v{VG + 5 * pp + min(d + 1, 4)}, v{VG + 5 * pp + d}, s67   // scale realign pair {pr}')


def emit_items(items):
    for x, kind, tag in items:
        e(x)
        if kind == 'vm':
            vm.issue(tag)
        elif kind == 'lg':
            lg.issue(tag)


# ------------------------------------------------------------------ prologue (temporaries in the weight ring v10..)
e('s_load_dwordx8 s[28:35], s[0:1], 32               // A, MXSA, B, MXSB')
e('s_load_dwordx2 s[36:37], s[0:1], 144              // D')
e('v_readfirstlane_b32 s5, v0')
e('s_lshr_b32 s5, s5, 6                               // wave w (0..7)')
e('s_lshr_b32 s6, s5, 2                               // wr'); e('s_and_b32 s7, s5, 3                                // wc')
e('v_and_b32 v0, 63, v0                               // l')
e(f's_mov_b32 s39, {K}')
e('v_lshlrev_b32 v2, 4, v0                            // weight copy lane: 16l')
e('v_lshlrev_b32 v3, 2, v0                            // scale / dword copy lane: 4l')
# token copy voffset: group g = 8q + w (parity w&1): row (l>>3), LDS chunk slot l&7 holds chunk (l&7) ^ (((8 (w&1) + (l>>3)) >> 1) & 7)
e('v_lshrrev_b32 v10, 3, v0'); e('v_and_b32 v11, 7, v0'); e('v_mul_u32_u24 v12, s39, v10')
e('s_and_b32 s64, s5, 1'); e('s_lshl_b32 s64, s64, 3'); e('v_add_u32 v13, s64, v10'); e('v_lshrrev_b32 v13, 1, v13'); e('v_and_b32 v13, 7, v13')
e('v_xor_b32 v13, v13, v11'); e('v_lshl_add_u32 v1, v13, 4, v12')
# token reads (st, h): st*STG + WST + 8192 wc + 128 p + 16 ((4h + q) ^ ((p>>1)&7)), p = l&15, q = l>>4
e('v_lshrrev_b32 v10, 4, v0'); e('v_and_b32 v11, 15, v0'); e('s_lshl_b32 s64, s7, 13')
for st in range(S):
    for h in range(2):
        e('v_lshrrev_b32 v12, 1, v11'); e('v_and_b32 v12, 7, v12'); e(f'v_add_u32 v13, {4 * h}, v10'); e('v_xor_b32 v12, v12, v13')
        e('v_lshlrev_b32 v13, 7, v11'); e(f'v_lshl_add_u32 v{4 + 2 * st + h}, v12, 4, v13'); e(f'v_add_u32 v{4 + 2 * st + h}, s64, v{4 + 2 * st + h}')
        e(f'v_add_u32 v{4 + 2 * st + h}, {st * STG + WST}, v{4 + 2 * st + h}')
e('s_mul_i32 s64, s6, 18432')
for st in range(S):   # weight reads: st*STG + 18432 wr + 16 l
    e(f'v_add_u32 v{8 + st}, s64, v2'); e(f'v_add_u32 v{8 + st}, {st * STG}, v{8 + st}')
for q in range(4):    # token copies: global (64 q + 8 w) K
    e(f's_lshl_b32 s63, s5, 3'); e(f's_add_u32 s63, s63, {64 * q}'); e(f's_mul_i32 s{40 + q}, s63, {K}')
e('s_lshl_b32 s88, s5, 10                            // token copy LDS offset 1024 w')
for k in range(4):    # weight pieces P = 8k + w: global (P>>1) 16K + 1024 (P&1), LDS 1024 P
    e(f's_add_u32 s63, s5, {8 * k}'); e(f's_lshl_b32 s{82 + k}, s63, 10')
    e('s_lshr_b32 s65, s63, 1'); e(f's_mul_i32 s65, s65, {16 * K}'); e('s_and_b32 s66, s63, 1'); e('s_lshl_b32 s66, s66, 10')
    e(f's_add_u32 s{48 + k}, s65, s66')
for k in (4, 5):      # dword chunks c = 2w + k - 4: global (16 + (c>>3)) 16K + 256 (c&7), LDS 32768 + 256 c
    e('s_lshl_b32 s63, s5, 1'); e(f's_add_u32 s63, s63, {k - 4}'); e(f's_lshl_b32 s{82 + k}, s63, 8'); e(f's_add_u32 s{82 + k}, s{82 + k}, 32768')
    e('s_lshr_b32 s65, s63, 3'); e(f's_mul_i32 s65, s65, {16 * K}'); e(f's_add_u32 s65, s65, {16 * 16 * K}'); e('s_and_b32 s66, s63, 7'); e('s_lshl_b32 s66, s66, 8')
    e(f's_add_u32 s{48 + k}, s65, s66')
for g in range(5):
    e(f's_mov_b32 s{57 + g}, {g * K}')
e('s_cmp_eq_u32 s6, 0'); e('s_mov_b32 s64, 0x06030401'); e('s_cselect_b32 s67, 0x03020100, s64   // scale selector (wr = 1: mid group)')
e('s_and_b32 s65, s2, 7'); e('s_lshr_b32 s64, s2, 3'); e('s_and_b32 s62, s64, 3                  // i')
e('s_lshr_b32 s64, s64, 2'); e(f's_mul_i32 s65, s65, {NT_N // 8}'); e('s_add_u32 s63, s64, s65              // n')
if opt.get('MAP', 'xcd') == 'lin':
    e('s_and_b32 s62, s2, 3'); e('s_lshr_b32 s63, s2, 2')
e('s_waitcnt lgkmcnt(0)')
def base(dst, lo, terms):
    for k_, x in enumerate(terms):
        e(x if k_ == 0 else x.replace('s64', 's65', 1))
        if k_:
            e('s_add_u32 s64, s64, s65')
    e(f's_add_u32 s{dst}, s{lo}, s64'); e(f's_addc_u32 s{dst + 1}, s{lo + 1}, 0')
base(8, 32, [f's_mul_i32 s64, s63, {TT * K}'])
base(12, 28, [f's_mul_i32 s64, s62, {288 * K}'])
base(16, 30, [f's_mul_i32 s64, s62, {9 * K}', f's_mul_i32 s64, s6, {4 * K}'])
base(20, 34, [f's_mul_i32 s64, s63, {8 * K}', f's_mul_i32 s64, s7, {2 * K}'])
base(24, 36, [f's_mul_i32 s64, s63, {TT * 2 * M}', f's_mul_i32 s64, s7, {64 * 2 * M}', 's_mul_i32 s64, s62, 576', 's_mul_i32 s64, s6, 288'])
for b in (8, 12, 16, 20, 24):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
for k_ in range(7):
    sc_load(0, k_)
emit_items(sum((wcopies(u) + tcopies(u) for u in range(S - 1)), []))
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o[0] in "WT" and o[1] == 0))})'); e('s_barrier')
emit_items(tok_reads(0))
for b in range(R):
    reads(b)
NXR = R

# ------------------------------------------------------------------ main loop (unrolled)
B2 = int(opt.get('B2', RB - R))
CPS = int(opt.get('CPS', 1)); CPE = int(opt.get('CPE', 1))
pend = []
for p in range(NP):
    t, i = SEQ[p]
    if p == FIRST[t]:
        e(f'/* K tile {t} */')
        e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, t=t: o[0] == "B" and o[1] == t))})')
        if t + S - 1 < KT:
            if t >= 1:
                e('s_barrier')
            pend += wcopies(t + S - 1) + tcopies(t + S - 1)
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: o[0] == "C" and o[1] == t // 2))})')
        if t % 2 == 0:
            perms(t // 2)
    if i == B2 and t + 1 < KT:
        assert not [x for x in pend if x[1] == 'vm'], 'copies not issued before B2'
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: o[0] in "WT" and o[1] == t + 1))})'); e('s_barrier')
        pend += tok_reads(t + 1)
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p: o[0] == "A" and o[1] == p))})')
    sc = [(lambda pr=t // 2 + 1, k_=k_: sc_load(pr, k_)) for k_ in range(7)] if (t % 2 == 0 and i == 1 and t // 2 + 1 < KT // 2) else []
    for j in range(JB):
        mfma(p, j)
        if j == 0:
            tgt = min(p + R, NP - 1)
            if i < B2 and SEQ[tgt][0] != t:
                tgt = FIRST[t] + RB - 1
            while NXR <= tgt:
                reads(NXR); NXR += 1
        if sc and j >= 1:
            sc.pop(0)()
        slot = i * JB + j
        if pend and (i >= B2 or slot % CPE == 0):
            n_ = CPS if i < B2 else 4
            emit_items(pend[:n_]); del pend[:n_]
    for f in sc:
        f()
assert not pend

# ------------------------------------------------------------------ epilogue: 2 rounds of 32 tokens per wave through the ring
TA, VE = 10, 20                               # temporaries v10..v15, staging addresses v16/v17, data/addresses v20..v37
e('s_waitcnt vmcnt(0)'); e('s_barrier                                  // ring free')
e('v_lshrrev_b32 v10, 4, v0'); e('v_and_b32 v11, 15, v0')
e('s_mul_i32 s64, s5, 9216'); e('v_mov_b32 v16, 288'); e('v_mul_u32_u24 v16, v16, v11'); e('v_lshl_add_u32 v16, v10, 3, v16'); e('v_add_u32 v16, s64, v16')
e('v_add_u32 v17, s64, v2                              // staging read: wave base + 16 l')
e('s_nop 7'); e('s_nop 7')
for x in range(144):
    assert (x * 3641) >> 16 == x // 18
for rnd in range(2):
    for i in range(RB):
        for jj in range(2):
            a = 16 * i + 4 * (2 * rnd + jj)
            for r in range(4):
                e(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}')
            e(f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}'); e(f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}')
            e(f'ds_write_b64 v16, v[{TA + 4}:{TA + 5}] offset:{4608 * jj + 32 * i}')
    e('s_waitcnt lgkmcnt(0)')
    for r0 in range(0, 9, 3):
        for s in range(r0, r0 + 3):
            e(f'ds_read_b128 v[{VE + 4 * (s - r0)}:{VE + 4 * (s - r0) + 3}], v17 offset:{1024 * s}')
        for s in range(r0, r0 + 3):
            o = VE + 12 + 2 * (s - r0)
            e(f'v_add_u32 v{o}, {10 * s}, v0'); e(f'v_mul_u32_u24 v{o + 1}, 3641, v{o}'); e(f'v_lshrrev_b32 v{o + 1}, 16, v{o + 1}')
            e(f'v_lshlrev_b32 v{o}, 4, v{o}'); e(f's_mov_b32 s65, {2 * M - 288}'); e(f'v_mad_u32_u24 v{o}, v{o + 1}, s65, v{o}')
        e('s_waitcnt lgkmcnt(0)')
        for s in range(r0, r0 + 3):
            e(f's_mov_b32 s65, {(32 * rnd + 3 * s) * 2 * M}')
            if 'DGNOST' not in DG:
                e(f'buffer_store_dwordx4 v[{VE + 4 * (s - r0)}:{VE + 4 * (s - r0) + 3}], v{VE + 12 + 2 * (s - r0)}, s[24:27], s65 offen offset:0')
e('s_endpgm')

# ------------------------------------------------------------------ splice
T = open(src).read()
head = T[:T.index('.end_amdgpu_metadata')] + '.end_amdgpu_metadata\n'
name = re.search(r'\.amdhsa_kernel (\S+)', T).group(1)
head = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', head)
head = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {LDS}', head)
head = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 256', head)
head = re.sub(r'\.amdhsa_accum_offset \d+', f'.amdhsa_accum_offset {NV4}', head)
head = re.sub(r'\.amdhsa_user_sgpr_count \d+', '.amdhsa_user_sgpr_count 2', head)
head = re.sub(r'\.amdhsa_user_sgpr_kernarg_preload_length \d+', '.amdhsa_user_sgpr_kernarg_preload_length 0', head)
head = re.sub(r'\.max_flat_workgroup_size: +\d+', '.max_flat_workgroup_size:    512', head)
head = re.sub(r'\.vgpr_count: +\d+', '.vgpr_count:     256', head)
out = head + f'{name}:\n' + '\n'.join(code) + '\n'
open(dst, 'w').write(out)
print(dst, dict(M=M, N=N, K=K, R=R, NS=NS, B2=B2, GRID=GRID, LDS=LDS, VGPR=NV4), 'instructions', sum(1 for c in code if not c.startswith('/*')))
