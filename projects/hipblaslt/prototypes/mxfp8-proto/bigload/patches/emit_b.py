#!/usr/bin/env python3
"""big16k design B: MXFP8 GEMM M=25600 N=512 K=6144 (hipBLASLt descriptor dims) on 248 workgroups, hand-written.

usage: emit_b.py TEMPLATE.s DST.s [KEY=VAL ...]

Workgroup tile MT208x256: 208 weight rows (13 blocks of 16) x 256 tokens, 124 weight tiles x 2 token tiles = 248
workgroups (the last weight tile has 16 valid rows; rows past M read as zero and are not stored). 4 waves split the
tokens: wave w owns tokens 64w..64w+63 (4 blocks j) and all 13 weight blocks i: 52 MFMA 16x16x128 per K tile of 128,
acc a[16i+4j : +3].
  weights: preshuffled (COL16_4R16), LDS-DMA into an S-stage LDS ring (26 KB per stage: 13 blocks x 2 KB, the
           preshuffled bytes as they are), read R blocks ahead into an NS-slot register ring; one barrier per K tile.
  tokens:  straight to VGPRs (8 dwordx4 per wave per K tile), DT K tiles ahead in NTB register buffers.
  scales:  per K-tile pair 8 weight 32-row-group dwords (realigned with v_perm when the tile starts in the middle of a
           group, odd weight tile) and 2 token-group dwords per lane, straight to VGPRs, one pair ahead.
  output:  BF16 via wave-private LDS staging (416-byte token rows), 16-byte stores.
Workgroup -> tile: g = (wg % 8) * 31 + wg / 8, weight tile g / 2, token tile g % 2. Launch-specific (M, N, K, alpha 1,
beta 0, no bias/activation); no argument guards. Every possibly out-of-range offset is in the VGPR offset (the buffer
range check does not include soffset).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
S = int(opt.get('S', 4)); DT = int(opt.get('DT', 2)); NTB = int(opt.get('NTB', 4)); R = int(opt.get('R', 3))
NS = int(opt.get('NS', 8)); NT = int(opt.get('NT', 48)); GRID = int(opt.get('GRID', 248)); FOLD = int(opt.get('FOLD', 0))
NTS = ' nt' if 'STNT' in opt else ''
M, N, K = 25600, 512, 6144
NB = 13; STG = NB * 2048                    # weight blocks per tile, LDS stage bytes
TLDS = 'TLDS' in opt                        # tokens by LDS-DMA (whole lines) into wave-private 2-stage rings, ds_read
TB0 = S * STG                               # TLDS: token stages at TB0 + 32768 st + 8192 w
if TLDS:
    NTB = 2; DT = 1
assert NTB >= DT + 1 and NS >= R + 2 and 3 <= S <= 6 and S * STG + (65536 if TLDS else 0) <= 163840 and NTB <= 4 and NS <= 8

# VGPRs
VTK = 2; VDT = 3; VRD = 10; VSA = 16; VSB = 24   # token lane off; DTL offs (7); LDS read bases (S); scale lane offs
VSC = [26, 43]                              # scale buffers: raw 8, virtual 7, token 2
NP = 2
if TLDS:
    NP = int(opt.get('NP', 3)); VSC = [136, 153, 170][:NP]
VTB = 64                                    # token buffers v[64 + 32b : +31]
VWR = 192                                   # weight ring v[192 + 8s : +7]
code = []; e = code.append


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, tag):
        self.seq.append(tag)
    def cnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(o)), default=-1)
        return len(self.seq) - 1 - last


vm, lg = Sim(), Sim()
SEQ = [(t, i) for t in range(NT) for i in range(NB)]


def t_load(u, j, h):
    b = VTB + 32 * (u % NTB) + 8 * j + 4 * h
    e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v{VTK}, s[12:15], s{40 + j} offen offset:{0 if "DGLINE" in opt else 64 * h}   // T({u}) j{j} h{h}')
    vm.issue(('T', u))
    if j == 3 and h == 1:
        e('s_add_u32 s12, s12, 128'); e('s_addc_u32 s13, s13, 0')


def t_dtl(u, q):
    """TLDS: token rows 64w + 8q .. +7 of tile u, whole 128-byte lines, into stage u%2 (chunks XOR-swizzled)."""
    e(f's_add_u32 m0, s66, {32768 * (u % 2) + 1024 * q}')
    e(f'buffer_load_dwordx4 v{134 + (q & 1)}, s[12:15], s{72 + q} offen offset:0 lds   // T({u}) q{q}')
    vm.issue(('T', u))
    if q == 7:
        e('s_add_u32 s12, s12, 128'); e('s_addc_u32 s13, s13, 0')


def t_reads(u):
    """TLDS: tokens of tile u from the wave's LDS stage into register buffer u%2."""
    for j in range(4):
        for h in range(2):
            b = VTB + 32 * (u % 2) + 8 * j + 4 * h
            e(f'ds_read_b128 v[{b}:{b + 3}], v{128 + 2 * (u % 2) + h} offset:{2048 * j}   // Tr({u}) j{j} h{h}')
            lg.issue(('T', u))


def w_dtl(u, m):
    st = u % S
    e(f's_add_u32 m0, s{51 + m}, {st * STG}')
    e(f'buffer_load_dwordx4 v{VDT + m}, s[8:11], 0 offen offset:0 lds   // W({u}) m{m}')
    vm.issue(('W', u))
    if m == 6:
        e('s_add_u32 s8, s8, 2048'); e('s_addc_u32 s9, s9, 0'); e('s_sub_u32 s10, s10, 2048')


def sc_load(p, k):
    """k 0..7 weight-scale groups g0+k, 8..9 token-scale groups of pair p."""
    b = VSC[p % NP]
    if k < 8:
        e(f'buffer_load_dword v{b + k}, v{VSA + k}, s[16:19], 0 offen offset:0   // SA pair {p} g{k}')
    else:
        e(f'buffer_load_dword v{b + 15 + k - 8}, v{VSB + k - 8}, s[20:23], 0 offen offset:0   // SB pair {p} g{k - 8}')
    vm.issue(('C', p))
    if k == 9:
        e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0'); e('s_sub_u32 s18, s18, 256')
        e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def perm(p):
    b = VSC[p % NP]
    for vg in range(7):
        e(f'v_perm_b32 v{b + 8 + vg}, v{b + vg + 1}, v{b + vg}, s38')


def reads(p):
    t, i = SEQ[p]; st = t % S; sl = VWR + 8 * (p % NS)
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VRD + st} offset:{2048 * i + 1024 * h}   // W({t},{i}) h{h}')
        lg.issue(('R', p))


def mfma(p, j):
    t, i = SEQ[p]
    a = 16 * i + 4 * j; sl = VWR + 8 * (p % NS); tb = VTB + 32 * (t % NTB) + 8 * j; b = VSC[(t // 2) % NP]
    if 'NOMFMA' in opt:
        e('s_nop 0'); return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{sl}:{sl + 7}], v[{tb}:{tb + 7}], a[{a}:{a + 3}], '
      f'v{b + 8 + (i >> 1)}, v{b + 15 + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{t & 1},{t & 1}] cbsz:0 blgp:0')


# ------------------------------------------------------------------ prologue
e('s_load_dwordx8 s[28:35], s[0:1], 32               // A, MXSA, B, MXSB')
e('s_load_dwordx2 s[36:37], s[0:1], 144              // D')
e('v_readfirstlane_b32 s5, v0'); e('s_lshr_b32 s5, s5, 6                               // wave w')
e('s_and_b32 s69, s2, 7'); e('s_lshr_b32 s70, s2, 3'); e(f's_mul_i32 s69, s69, {GRID // 8}'); e('s_add_u32 s69, s69, s70   // g')
e('s_and_b32 s7, s69, 1                               // nt'); e('s_lshr_b32 s6, s69, 1                              // T')
if GRID > 248:
    e('s_min_u32 s6, s6, 123')
e('s_and_b32 s69, s6, 1'); e('s_cmp_eq_u32 s69, 1'); e('s_mov_b32 s38, 0x03020100'); e('s_mov_b32 s39, 0x06030401')
e('s_cselect_b32 s38, s39, s38                      // scale realign selector (odd T)')
e('v_and_b32 v1, 63, v0'); e('v_lshrrev_b32 v240, 4, v1'); e('v_and_b32 v241, 15, v1')
# token lane offset: (64w + (l&15))*K + 16(l>>4)
e('s_lshl_b32 s69, s5, 6'); e('v_add_u32 v242, s69, v241'); e(f's_mov_b32 s39, {K}'); e('v_mul_lo_u32 v242, s39, v242')
e(f'v_lshl_add_u32 v{VTK}, v240, 4, v242')
if 'DGLINE' in opt:   # diagnostic (wrong data): token loads read whole 128-byte lines, lane l -> row l>>3, chunk l&7
    e('v_lshrrev_b32 v242, 3, v1'); e('s_lshl_b32 s69, s5, 6'); e('v_add_u32 v242, s69, v242'); e(f's_mov_b32 s39, {K}'); e('v_mul_lo_u32 v242, s39, v242')
    e('v_and_b32 v243, 7, v1'); e(f'v_lshl_add_u32 v{VTK}, v243, 4, v242')
# LDS read bases: st*STG + 256(l>>4) + 16(l&15)
e('v_lshlrev_b32 v243, 8, v240'); e(f'v_lshl_add_u32 v{VRD}, v241, 4, v243')
for st in range(1, S):
    e(f'v_add_u32 v{VRD + st}, {st * STG}, v{VRD}')
if TLDS:
    # DTL lane offsets (64w + (l>>3))*K + 16*((l&7) ^ (4(q&1) + (l>>4))) for q parity; soffset 8qK
    e('v_lshrrev_b32 v236, 3, v1'); e('s_lshl_b32 s69, s5, 6'); e('v_add_u32 v236, s69, v236'); e(f's_mov_b32 s39, {K}'); e('v_mul_lo_u32 v236, s39, v236')
    e('v_and_b32 v237, 7, v1'); e('v_xor_b32 v238, v237, v240'); e('v_lshl_add_u32 v134, v238, 4, v236')
    e('v_add_u32 v239, 4, v240'); e('v_xor_b32 v238, v237, v239'); e('v_lshl_add_u32 v135, v238, 4, v236')
    for q in range(8):
        e(f's_mov_b32 s{72 + q}, {q * 8 * K}')
    e('s_lshl_b32 s66, s5, 13'); e(f's_add_u32 s66, s66, {TB0}')
    # read bases: TB0 + 32768 st + 8192 w + 128(l&15) + 16(((l>>4) + 4h) ^ ((l>>1)&7))
    e('v_lshrrev_b32 v236, 1, v1'); e('v_and_b32 v236, 7, v236'); e('v_lshlrev_b32 v237, 7, v241'); e('v_add_u32 v237, s66, v237')
    for st in range(2):
        for h in range(2):
            e(f'v_add_u32 v238, {4 * h}, v240'); e('v_xor_b32 v238, v238, v236'); e(f'v_lshl_add_u32 v{128 + 2 * st + h}, v238, 4, v237')
            if st:
                e(f'v_add_u32 v{128 + 2 * st + h}, 32768, v{128 + 2 * st + h}')
e(f'v_lshlrev_b32 v{VSA}, 2, v1')
e(f's_mov_b32 s39, {K}')
for k in range(1, 8):
    e(f'v_add_u32 v{VSA + k}, s39, v{VSA + k - 1}')
e(f'v_mov_b32 v{VSB}, v{VSA}'); e(f'v_mov_b32 v{VSB + 1}, v{VSA + 1}')
for j in range(4):
    e(f's_mov_b32 s{40 + j}, {j * 16 * K}')
# DTL per wave: load m covers block bm = (w>>1) + 2m (waves 2, 3: the 7th load repeats block 10's half), half w&1.
# VGPR offset 16l + 1024(w&1) + 16K bm; m0 base 2048 bm + 1024(w&1)
e('s_lshr_b32 s69, s5, 1'); e('s_and_b32 s71, s5, 1'); e('s_lshl_b32 s71, s71, 10')
e(f'v_lshl_add_u32 v244, v1, 4, s71')
for m in range(7):
    e(f's_add_u32 s70, s69, {2 * m}'); e('s_min_u32 s70, s70, 12')
    e(f's_mul_i32 s39, s70, {16 * K}'); e(f'v_add_u32 v{VDT + m}, s39, v244')
    e(f's_lshl_b32 s{51 + m}, s70, 11'); e(f's_add_u32 s{51 + m}, s{51 + m}, s71')
e('s_waitcnt lgkmcnt(0)')


def srd(base, lo, offs, limit):
    e(f's_mov_b32 s{base}, s{lo}'); e(f's_mov_b32 s{base + 1}, s{lo + 1}')
    for x in offs:
        e(x)
    e(f's_add_u32 s{base}, s{base}, s69'); e(f's_addc_u32 s{base + 1}, s{base + 1}, 0')
    e(f's_mov_b32 s{base + 2}, {limit}'); e(f's_mov_b32 s{base + 3}, 0x20000')


# weights: base 13T 16-row groups, records M*K - base (rows past M read as zero)
srd(8, 28, [f's_mul_i32 s69, s6, {NB * 16 * K}'], M * K); e('s_sub_u32 s10, s10, s69')
# weight scales: g0 = 13T >> 1 32-row groups, records (M/32 - g0) * K
srd(16, 30, [f's_mul_i32 s70, s6, {NB}', 's_lshr_b32 s70, s70, 1', f's_mul_i32 s69, s70, {K}'], M // 32 * K); e('s_sub_u32 s18, s18, s69')
srd(12, 32, [f's_mul_i32 s69, s7, {256 * K}'], '0xffffffff')
srd(20, 34, ['s_lshl_b32 s69, s7, 3', 's_lshl_b32 s70, s5, 1', 's_add_u32 s69, s69, s70', f's_mul_i32 s69, s69, {K}'], '0xffffffff')
# D: base 2*208T + (256 nt + 64 w) * 2M; records relative to the shifted base
srd(24, 36, [f's_mul_i32 s69, s6, {2 * 16 * NB}', 's_lshl_b32 s70, s7, 2', 's_add_u32 s70, s70, s5',
             f's_mul_i32 s70, s70, {64 * 2 * M}', 's_add_u32 s69, s69, s70'], M * N * 2); e('s_sub_u32 s26, s26, s69')

# initial loads: scales pair 0, tokens T(0..DT-1), W(0..S-2)
for k in range(10):
    sc_load(0, k)
for u in range(2 if TLDS else DT):
    for j in range(4):
        for h in range(2):
            if TLDS:
                t_dtl(u, 2 * j + h)
            else:
                t_load(u, j, h)
for u in range(S - 1):
    for m in range(7):
        w_dtl(u, m)
for k in range(16 * NB):
    e(f'v_accvgpr_write_b32 a{k}, 0')
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("W", 0)))})'); e('s_barrier')
if TLDS:
    e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("T", 0)))})'); t_reads(0)
for p in range(R):
    reads(p)


def vload_plan(t):
    """(block, fn): tokens T(t+DT) in blocks 0..7; scales of pair t/2+1 (t even) in blocks 3..7; DTL W(t+S-1) after
    the barrier (blocks JB..12)."""
    ops = []; JB = NB - R
    if TLDS:
        if t + 2 < NT:
            for q in range(8):
                ops.append((q // 2, (lambda u=t + 2, q=q: t_dtl(u, q))))
        if t + 1 < NT:
            def tr(u=t + 1):
                e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: o == ("T", u)))})'); t_reads(u)
            ops.append((int(opt.get('TRB', 6)), tr))
    u = t + DT
    if u < NT and not TLDS:
        k = 0
        for j in range(4):
            for h in range(2):
                ops.append((k, (lambda u=u, j=j, h=h: t_load(u, j, h)))); k += 1
    if t % 2 == 0 and t // 2 + 1 < NT // 2:
        for k in range(10):
            ops.append((3 + k // 2, (lambda p=t // 2 + 1, k=k: sc_load(p, k))))
    u = t + S - 1
    if t + 1 < NT and u < NT:
        for m in range(7):
            ops.append((JB + (m * R) // 7, (lambda u=u, m=m: w_dtl(u, m))))
    return ops


plans = {t: vload_plan(t) for t in range(NT)}
seen = set(); tstart = []
for p, (t, i) in enumerate(SEQ):
    if t not in seen:
        seen.add(t); tstart.append(len(code))
        e(f'/* K tile {t} */')
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: (o[0] == "T" and o[1] <= t and not TLDS) or (o[0] == "C" and o[1] <= t // 2)))})')
        if t % 2 == 0:
            perm(t // 2)
    if p + R < len(SEQ):
        u = SEQ[p + R][0]
        if SEQ[p + R][1] == 0 and u > 0:      # first read of tile u: W(u) in every wave's LDS
            e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: o[0] == "W" and o[1] <= u))})'); e('s_barrier')
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p, t=t: (o[0] == "R" and o[1] <= p) or (o[0] == "T" and o[1] <= t)))})')
    mine = [f for (blk, f) in plans[t] if blk == i]
    per = -(-len(mine) // 3)
    for j in range(4):
        mfma(p, j)
        if j == 0 and p + R < len(SEQ):
            reads(p + R)
        if j >= 1:
            for f in mine[per * (j - 1):per * j]:
                f()

if FOLD:
    tstart.append(len(code)); U = FOLD
    body = lambda t: code[tstart[t]:tstart[t + 1]]
    norm = lambda x: re.sub(r'(vmcnt|lgkmcnt)\(\d+\)', r'\1(N)', re.sub(r'/\*.*\*/', '', x).split('//')[0]).strip()
    same = lambda a, b: len(a) == len(b) and all(norm(x) == norm(y) for x, y in zip(a, b))
    nloop = 1
    while (nloop + 1) * U <= NT and all(same(body(t), body(t % U)) for t in range(nloop * U, (nloop + 1) * U)):
        nloop += 1
    assert nloop >= 2, 'nothing to fold'
    loop = [list(body(t)) for t in range(U)]
    for t in range(U, nloop * U):
        for k, (x, y) in enumerate(zip(body(t), loop[t % U])):
            mx = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', x); my = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', y)
            if mx and mx != my:
                z = y
                for (kx, vx), (ky, vy) in zip(mx, my):
                    z = z.replace(f'{ky}({vy})', f'{ky}({min(int(vx), int(vy))})')
                loop[t % U][k] = z
    tail = code[tstart[nloop * U]:]
    del code[tstart[0]:]
    e(f's_mov_b32 s68, {nloop}'); e('label_L512B_Loop:')
    for b_ in loop:
        code.extend(b_)
    e('s_sub_u32 s68, s68, 1'); e('s_cmp_eq_u32 s68, 0'); e('s_cbranch_scc0 label_L512B_Loop')
    code.extend(tail)
    print('folded', nloop, 'trips of', U, 'tiles; tail', NT - nloop * U, 'tiles')

# ------------------------------------------------------------------ epilogue: wave-private LDS staging (32 tokens x
# 416 bytes per wave and half, ring stages 0-1 after a barrier); per half 13 x 16-byte stores per lane,
# lane z = 64s + l -> token z/26, chunk z%26; chunks past M (last weight tile) get an out-of-range offset
e('s_nop 15'); e('s_barrier')
e('v_lshrrev_b32 v240, 4, v1'); e('v_and_b32 v241, 15, v1')   # q, l&15 again (v240/v241 were ring registers)
if 'DBGACC' in opt:   # diagnostic: acc = weight row in tile (1) or token in workgroup tile (2), to check the store map
    e('v_lshlrev_b32 v250, 2, v240')                                     # 4q
    e('s_lshl_b32 s39, s5, 6'); e('v_add_u32 v251, s39, v241')           # 64w + (l&15)
    for i in range(NB):
        for j in range(4):
            for r in range(4):
                if opt['DBGACC'] == '1':
                    e(f'v_add_u32 v252, {16 * i + r}, v250')
                else:
                    e(f'v_add_u32 v252, {16 * j}, v251')
                e('v_cvt_f32_u32 v252, v252'); e(f'v_accvgpr_write_b32 a{16 * i + 4 * j + r}, v252')
    e('s_nop 4')
e(f's_mul_i32 s69, s5, {32 * 416}                     // wave staging base')
if TLDS:
    e(f's_add_u32 s69, s69, {TB0}')
e('s_movk_i32 s39, 416'); e('v_mul_u32_u24 v244, v241, s39'); e('v_lshl_add_u32 v244, v240, 3, v244'); e('v_add_u32 v244, s69, v244')
e(f's_mul_i32 s70, s6, {16 * NB}'); e(f's_sub_u32 s70, {M}, s70'); e('s_lshr_b32 s70, s70, 3'); e('s_min_u32 s70, s70, 26')
e('v_mov_b32 v249, 0x7ffffff0')
for s_ in range(13):
    e(f'v_add_u32 v245, {64 * s_}, v1'); e('s_movk_i32 s39, 2521'); e('v_mul_u32_u24 v246, v245, s39'); e('v_lshrrev_b32 v246, 16, v246')
    e('s_movk_i32 s39, 26'); e('v_mul_u32_u24 v247, v246, s39'); e('v_sub_u32 v247, v245, v247')
    e('s_movk_i32 s39, 416'); e('v_mul_u32_u24 v248, v246, s39'); e(f'v_lshl_add_u32 v{48 + s_}, v247, 4, v248'); e(f'v_add_u32 v{48 + s_}, s69, v{48 + s_}')
    e(f's_mov_b32 s39, {2 * M}'); e('v_mul_lo_u32 v248, v246, s39'); e(f'v_lshl_add_u32 v{64 + s_}, v247, 4, v248')
    e('v_cmp_lt_u32 vcc, v247, s70'); e(f'v_cndmask_b32 v{64 + s_}, v249, v{64 + s_}, vcc')
for hf in range(2):
    for jj in range(2):
        j = 2 * hf + jj
        for i in range(NB):
            a = 16 * i + 4 * j
            for r in range(4):
                e(f'v_accvgpr_read_b32 v{80 + r}, a{a + r}')
            e('s_nop 1'); e('v_cvt_pk_bf16_f32 v84, v80, v81'); e('v_cvt_pk_bf16_f32 v85, v82, v83')
            e(f'ds_write_b64 v244, v[84:85] offset:{16 * 416 * jj + 32 * i}')
    e('s_waitcnt lgkmcnt(0)')
    for s_ in range(13):
        e(f'ds_read_b128 v[{96 + 4 * s_}:{96 + 4 * s_ + 3}], v{48 + s_}')
    e('s_waitcnt lgkmcnt(0)')
    e(f's_mov_b32 s71, {hf * 32 * 2 * M}')
    for s_ in range(13):
        e(f'buffer_store_dwordx4 v[{96 + 4 * s_}:{96 + 4 * s_ + 3}], v{64 + s_}, s[24:27], s71 offen offset:0{NTS}')
e('s_endpgm')

T_ = open(src).read()
head = T_[:T_.index('.end_amdgpu_metadata')] + '.end_amdgpu_metadata\n'
name = re.search(r'\.amdhsa_kernel (\S+)', T_).group(1)
lds = S * STG + (65536 if TLDS else 0)
head = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {lds}', head)
head = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {lds}', head)
head = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 512', head)
head = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 256', head)
head = re.sub(r'\.amdhsa_user_sgpr_count \d+', '.amdhsa_user_sgpr_count 2', head)
head = re.sub(r'\.amdhsa_user_sgpr_kernarg_preload_length \d+', '.amdhsa_user_sgpr_kernarg_preload_length 0', head)
open(dst, 'w').write(head + f'{name}:\n' + '\n'.join(code) + '\n')
print(dst, dict(S=S, DT=DT, NTB=NTB, R=R, NS=NS, GRID=GRID), 'instructions', sum(1 for c in code if not c.startswith('/*')))
