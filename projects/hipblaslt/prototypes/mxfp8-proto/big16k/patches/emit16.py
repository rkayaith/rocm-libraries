#!/usr/bin/env python3
"""big16k: hand-written MXFP8 GEMM kernel for M=5120 N=16384 K=2048 (hipBLASLt descriptor dims), spliced into a
generated TensileLite kernel's header/metadata (launch_bridge maps the kernel arguments by name). From round8/l512 emit_l.py.

usage: emit16.py TEMPLATE.s DST.s [KEY=VAL ...]

PyTorch Y[16384,5120] = X[16384,2048] @ W[5120,2048].T. A = weights (M=5120, preshuffled COL16_4R16 =
shuffle_weight(16,16)), B = tokens (N=16384, row-major [16384,2048]), K = 2048 = 16 K tiles of 128, BF16 D[m + 5120 n].
Workgroup tile MT256x256 (256 weight rows x 256 tokens), 1280 tiles (20 weight x 64 token tiles), 4 waves; wave w owns
weight rows 64w..64w+63 (4 blocks i of 16) and all 256 tokens (16 blocks j): 64 MFMA 16x16x128 per K tile, acc a[16j+4i : +3].
  weights: straight to VGPRs (8 dwordx4 per wave per K tile), D K tiles ahead in NW = D+1 register buffers.
  tokens:  LDS-DMA into an S-stage LDS ring (32 KB per stage, 16-byte chunks XOR-swizzled so ds_read_b128 is
           conflict free), read R token blocks ahead into an NS-slot register ring; one barrier per K tile.
  scales:  hipBLASLt MX scale layout (32-row groups, 256 bytes per 256-K step, lane l = dword l); per K-tile pair
           2 weight-scale + 8 token-scale dwords per lane straight to VGPRs, one pair ahead.
Workgroup -> tile (GRID = 1280 workgroups, one tile each): g = (wg % 8) * 160 + wg / 8 (XCD-contiguous, as FlyDSL's
_xcd_swizzle_any), groups of GM token tiles x 20 weight tiles, token tile fastest (FlyDSL's group-of-WGM swizzle, GM = 4
is its _x4). Launch-specific (M, N, K, alpha 1, beta 0, no bias/activation); no argument guards.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
S = int(opt.get('S', 4)); D = int(opt.get('D', 2)); R = int(opt.get('R', 3)); NS = int(opt.get('NS', 8))
NW = int(opt.get('NW', D + 1)); NT = int(opt.get('NT', 16)); JB = 16 - R          # barrier X_t at the start of block JB of tile t
assert NW >= D + 1 and NS >= R + 2 and NW <= 4 and S >= 3 and NS * 8 <= 64
M, N, K = 5120, 16384, 2048
MT_N, NT_N = M // 256, N // 256   # 20 weight tiles, 64 token tiles
WPOL = {'': '', 'nt': ' nt', 'sc1': ' sc1', 'ntsc1': ' nt sc1', 'sc0': ' sc0', 'sc0sc1': ' sc0 sc1'}[opt.get('WPOL', '')]   # weight-load cache policy
BPOL = {'': '', 'nt': ' nt', 'sc1': ' sc1', 'sc0': ' sc0'}[opt.get('BPOL', '')]

WLDS = 'WLDS' in opt                        # weights by LDS-DMA into wave-private LDS stages, then ds_read (D = 2)
NP = int(opt.get('NP', 2))                  # scale pair buffers
if WLDS:
    assert D == 2 and S == 3
    NW = 2
# ------------------------------------------------------------------ registers
VW = 16                                     # weight buffers v[16 + 32b : +31]
VT = 144                                    # token ring v[144 + 8s : +7]
VS = 208                                    # scale buffers: pair p -> v[208 + 10(p%NP)] (2 weight + 8 token)
VR = 80 if WLDS else 228                    # LDS read bases v[VR + 2st + h]
VWL = 86                                    # WLDS: weight LDS read base (wave stage base + 16 l)
TMP = 96 if WLDS else 16                    # epilogue temporaries of the overlapped half-0 store
WLB = 32768 * S                             # WLDS: weight stages at WLB + 16384 w + 8192 st
assert VR + 2 * S <= (86 if WLDS else 240) and VS + 10 * NP <= 240
SW_OFF, SQ_OFF, SG_OFF = 40, 44, 52         # soffset constants: weight block i, DTL q, scale group g

TAILH = int(opt.get('TAILH', 0))   # last TAILH tiles computed per token half (half 0 first), half-0 store overlapped
assert TAILH <= min(S, NW)
SEQ = [(t, j) for t in range(NT - TAILH) for j in range(16)]
SEQ += [(t, j) for hf in range(2) for t in range(NT - TAILH, NT) for j in range(8 * hf, 8 * hf + 8)]
POS = {b: p for p, b in enumerate(SEQ)}
code = []
e = code.append


class Sim:
    """issue order of the per-wave VMEM ops (in-order completion) and of the LDS reads."""
    def __init__(self):
        self.seq = []
    def issue(self, tag):
        self.seq.append(tag)
    def cnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(o)), default=-1)
        return len(self.seq) - 1 - last


vm, lg = Sim(), Sim()


def w_load(u, i, h):
    b = VW + 32 * (u % NW) + 8 * i + 4 * h
    if WLDS:   # lane l's 16 bytes at stage + 1024(2i+h) + 16 l (the instruction offset also offsets the LDS address)
        off = 2048 * (u % 2) + 1024 * h
        e(f's_add_u32 m0, s66, {8192 * (u % 2) + 1024 * (2 * i + h) - off}')
        e('s_nop 0                                         // M0 write -> LDS-DMA hazard (1 wait state)')
        e(f'buffer_load_dwordx4 v2, s[8:11], s{SW_OFF + i} offen offset:{off}{WPOL} lds   // W({u}) i{i} h{h}')
    elif 'DGWDTL' in opt:   # diagnostic: weight loads as LDS-DMA into the token ring (wrong output), same bytes
        e(f's_add_u32 m0, s60, {1024 * (2 * i + h)}')
        e('s_nop 0                                         // M0 write -> LDS-DMA hazard (1 wait state)')
        e(f'buffer_load_dwordx4 v2, s[8:11], s{SW_OFF + i} offen offset:{2048 * (u % 2) + 1024 * h}{WPOL} lds   // W({u}) i{i} h{h}')
    else:
        e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v2, s[8:11], s{SW_OFF + i} offen offset:{2048 * (u % 2) + 1024 * h}{WPOL}   // W({u}) i{i} h{h}')
    vm.issue(('W', u))
    if i == 3 and h == 1 and u % 2 == 1 and 'DGWHOT' not in opt:   # DGWHOT: diagnostic, every K tile re-reads K tiles 0-1
        e('s_add_u32 s8, s8, 4096'); e('s_addc_u32 s9, s9, 0')


def b_load(u, q):
    st = u % S
    e(f's_add_u32 m0, s60, {st * 32768 + 1024 * q}')
    e('s_nop 0                                         // M0 write -> LDS-DMA hazard (1 wait state)')
    e(f'buffer_load_dwordx4 v{3 + (q & 1)}, s[12:15], s{SQ_OFF + q} offen offset:0{BPOL} lds   // B({u}) q{q}')
    vm.issue(('B', u))
    if q == 7:
        e('s_add_u32 s12, s12, 128'); e('s_addc_u32 s13, s13, 0')


def sc_load(p, k):
    """k 0..1 weight-scale groups, 2..9 token-scale groups of pair p."""
    b = VS + 10 * (p % NP) + k
    if k < 2:
        e(f'buffer_load_dword v{b}, v14, s[16:19], s{SG_OFF + k} offen offset:0   // SA pair {p} g{k}')
    else:
        e(f'buffer_load_dword v{b}, v14, s[20:23], s{SG_OFF + k - 2} offen offset:0   // SB pair {p} g{k - 2}')
    vm.issue(('C', p))
    if k == 9:
        e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
        e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def reads(p):
    """LDS reads of sequence position p (block seq[p]) into ring slot p % NS."""
    t, j = SEQ[p]; st = t % S; sl = VT + 8 * (p % NS)
    for h in range(1 if 'DGLDSH' in opt else 2):   # DGLDSH: diagnostic, half the LDS reads
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VR + 2 * st + h} offset:{2048 * j}   // T({t},{j}) h{h}')
        lg.issue(('T', p))


def wreads(u):
    """WLDS: weights of tile u from the wave's LDS stage u%2 into register buffer u%2."""
    for i in range(4):
        for h in range(2):
            b = VW + 32 * (u % 2) + 8 * i + 4 * h
            e(f'ds_read_b128 v[{b}:{b + 3}], v{VWL} offset:{8192 * (u % 2) + 1024 * (2 * i + h)}   // Wr({u}) i{i} h{h}')
            lg.issue(('W', u))


def mfma(p, i):
    t, j = SEQ[p]
    a = 16 * j + 4 * i; w = VW + 32 * (t % NW) + 8 * i; sl = VT + 8 * (p % NS); sc = VS + 10 * ((t // 2) % NP)
    if 'NOMFMA' in opt:
        e('s_nop 0'); return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{w}:{w + 7}], v[{sl}:{sl + 7}], a[{a}:{a + 3}], '
      f'v{sc + (i >> 1)}, v{sc + 2 + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{t & 1},{t & 1}] cbsz:0 blgp:0')


# ------------------------------------------------------------------ prologue
PRELOAD = 'PRELOAD' in opt   # kernel arguments 0..43 preloaded into s2..s12 (A in s10:s11), workgroup id in s13;
                             # the first weight tiles are issued before the kernel-argument wait
if PRELOAD:
    e('s_load_dwordx2 s[2:3], s[0:1], 0                 // backward-compatibility prologue (firmware without preload)')
    e('s_load_dwordx4 s[4:7], s[0:1], 8'); e('s_load_dwordx4 s[8:11], s[0:1], 24'); e('s_load_dword s12, s[0:1], 40'); e('s_waitcnt lgkmcnt(0)')
    e('s_branch label_B16_Main')
    for _ in range((256 - 40) // 4):
        e('s_nop 0')
    e('label_B16_Main:')
    e('s_mov_b64 s[28:29], s[10:11]                     // A (preloaded)'); e('s_mov_b32 s2, s13                                // workgroup id')
    e('s_load_dwordx2 s[30:31], s[0:1], 40               // MXSA'); e('s_load_dwordx4 s[32:35], s[0:1], 48   // B, MXSB')
else:
    e('s_load_dwordx8 s[28:35], s[0:1], 32               // A, MXSA, B, MXSB')
e('s_load_dwordx2 s[36:37], s[0:1], 144              // D')
e('v_readfirstlane_b32 s5, v0')
e('s_lshr_b32 s5, s5, 6                               // wave w')
GRID = int(opt.get('GRID', 1280)); GM = int(opt.get('GM', 4)); assert GM & (GM - 1) == 0 and NT_N % GM == 0
e('s_and_b32 s62, s2, 7'); e('s_lshr_b32 s63, s2, 3'); e(f's_mul_i32 s62, s62, {GRID // 8}'); e('s_add_u32 s62, s62, s63   // g')
GS = GM * MT_N; MAG = -(-(1 << 32) // GS)
e(f's_mov_b32 s64, {MAG}'); e('s_mul_hi_u32 s63, s62, s64                 // grp = g / (GM * 20)')
e(f's_mul_i32 s64, s63, {GS}'); e('s_sub_u32 s64, s62, s64                    // r = g % (GM * 20)')
e(f's_and_b32 s65, s64, {GM - 1}'); e(f's_lshl_b32 s63, s63, {GM.bit_length() - 1}'); e('s_add_u32 s63, s63, s65   // nt (token tile)')
e(f's_lshr_b32 s62, s64, {GM.bit_length() - 1}                // mt (weight tile)')
# lane values
e('v_and_b32 v1, 63, v0                               // l')
e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1')
e('v_lshlrev_b32 v2, 8, v20'); e('v_lshl_add_u32 v2, v21, 4, v2   // W lane: 256(l>>4) + 16(l&15)')
e('v_lshlrev_b32 v14, 2, v1                           // scale lane: 4l')
# DTL lane offsets: (64w + (l>>3))*K + 16*((l&7) ^ (4(q&1) + (l>>4)))
e('v_lshrrev_b32 v22, 3, v1'); e('s_lshl_b32 s38, s5, 6'); e('v_add_u32 v22, s38, v22')
e(f's_mov_b32 s39, {K}'); e('v_mul_lo_u32 v22, s39, v22'); e('v_and_b32 v23, 7, v1')
e('v_xor_b32 v24, v23, v20'); e('v_lshl_add_u32 v3, v24, 4, v22')
e('v_add_u32 v25, 4, v20'); e('v_xor_b32 v24, v23, v25'); e('v_lshl_add_u32 v4, v24, 4, v22')
# LDS read bases: st*32768 + 128(l&15) + 16*(((l>>4)+4h) ^ ((l>>1)&7))
e('v_lshrrev_b32 v26, 1, v1'); e('v_and_b32 v26, 7, v26'); e('v_lshlrev_b32 v27, 7, v21')
for h in range(2):
    e(f'v_add_u32 v28, {4 * h}, v20')     # operand chunk (l>>4) + 4h: lane group q holds K 16q.. and 64+16q..
    e('v_xor_b32 v28, v28, v26'); e(f'v_lshl_add_u32 v{VR + h}, v28, 4, v27')
for st in range(1, S):
    for h in range(2):
        e(f'v_add_u32 v{VR + 2 * st + h}, {st * 32768}, v{VR + h}')
# soffset constants
for i in range(4):
    e(f's_mov_b32 s{SW_OFF + i}, {i * 16 * K}')
def srd(base, lo, off_expr):
    e(f's_mov_b32 s{base}, s{lo}'); e(f's_mov_b32 s{base + 1}, s{lo + 1}')
    for x in off_expr:
        e(x)
    e(f's_add_u32 s{base}, s{base}, s64'); e(f's_addc_u32 s{base + 1}, s{base + 1}, s65')
    e(f's_mov_b32 s{base + 2}, 0xffffffff'); e(f's_mov_b32 s{base + 3}, 0x20000')
def w_srd():   # weights: (16mt + 4w) * 16K
    srd(8, 28, [f's_mul_i32 s64, s62, {16 * 16 * K}', f's_mul_i32 s65, s5, {4 * 16 * K}', 's_add_u32 s64, s64, s65', 's_mov_b32 s65, 0'])
if PRELOAD:
    w_srd()
    for u in range(D):
        for i in range(4):
            for h in range(2):
                w_load(u, i, h)
for q in range(8):
    e(f's_mov_b32 s{SQ_OFF + q}, {q * 8 * K}')
for g in range(8):
    e(f's_mov_b32 s{SG_OFF + g}, {g * K}')
e('s_lshl_b32 s60, s5, 13                             // DTL LDS wave base 8192w')
if WLDS:
    e('s_lshl_b32 s66, s5, 14'); e(f's_add_u32 s66, s66, {WLB}                  // weight stage base of this wave')
    e(f'v_lshl_add_u32 v{VWL}, v1, 4, s66')
e('s_waitcnt lgkmcnt(0)')
# SRDs
if not PRELOAD:
    w_srd()
srd(16, 30, [f's_mul_i32 s64, s62, {8 * K}', f's_mul_i32 s65, s5, {2 * K}', 's_add_u32 s64, s64, s65', 's_mov_b32 s65, 0'])
srd(12, 32, [f's_mul_i32 s64, s63, {256 * K}', 's_mov_b32 s65, 0'])
srd(20, 34, [f's_mul_i32 s64, s63, {8 * K}', 's_mov_b32 s65, 0'])
srd(24, 36, ['s_lshl_b32 s64, s62, 9', 's_lshl_b32 s65, s5, 7', 's_add_u32 s64, s64, s65',
             f's_mul_i32 s65, s63, {256 * M * 2}', 's_add_u32 s64, s64, s65', 's_mov_b32 s65, 0'])
# initial loads: scales pair 0, W(0..D-1), B(0..S-2)
for k in range(10):
    sc_load(0, k)
PRO = opt.get('PRO', 'wb')   # wb: W(0..D-1) then B(0..S-2); fast: W(0), B(0) first (the first barrier and tile 0 wait only on them)
order = ([('W', u) for u in range(D)] + [('B', u) for u in range(S - 1)]) if PRO == 'wb' else \
        ([('W', 0), ('B', 0)] + [('W', u) for u in range(1, D)] + [('B', u) for u in range(1, S - 1)])
for kind, u in order:
    if kind == 'W' and PRELOAD:
        continue
    if kind == 'W':
        for i in range(4):
            for h in range(2):
                w_load(u, i, h)
    else:
        for q in range(8):
            b_load(u, q)
for k in range(256):
    e(f'v_accvgpr_write_b32 a{k}, 0')
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("B", 0)))})'); e('s_barrier')
if WLDS:
    e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("W", 0)))})'); wreads(0)
for b in range(R):
    reads(b)

# ------------------------------------------------------------------ K loop (fully unrolled)
def vload_plan(t):
    """VMEM ops of tile t: (block, slot, fn). Weights W(t+D) one per block 0..7; scales of pair t/2+1 (t even) in
    blocks 8..12; DTL B(t+S-1) after the barrier (blocks JB..15)."""
    ops = []
    u = t + D
    if u < NT and 'DGNOW' not in opt:   # DGNOW: diagnostic, weights loaded only in the prologue
        k = 0
        for i in range(4):
            for h in range(2):
                ops.append(((k // 2) if WLDS else k, (lambda u=u, i=i, h=h: w_load(u, i, h)))); k += 1
    if WLDS and t + 1 < NT:
        WRB = int(opt.get('WRB', 4))
        def wr(u=t + 1):
            e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: o == ("W", u)))})'); wreads(u)
        ops.append((WRB, wr))
    if t % 2 == 0 and t // 2 + 1 < NT // 2:
        for k in range(10):
            ops.append((8 + k // 2, (lambda p=t // 2 + 1, k=k: sc_load(p, k))))
    u = t + S - 1
    if t + 1 < NT and u < NT and 'DGNOB' not in opt and not LSP:   # DGNOB: diagnostic, tokens loaded only in the prologue
        for q in range(8):
            ops.append((JB + (q * R) // 8, (lambda u=u, q=q: b_load(u, q))))
    return ops


LSP = 'LSP' in opt   # load spread: DTL q of B(t+S-1) at block JB+q (spilling into tile t+1), weights at blocks 5..12
def global_plans():
    pl = {t: [] for t in range(NT)}
    for t in range(NT):
        for blk, f in vload_plan(t):
            if LSP and blk < 8 and f.__defaults__ and len(f.__defaults__) == 3:   # weight loads -> blocks 5..12
                blk = 5 + blk
            pl[t].append((blk, f))
        u = t + S - 1
        if LSP and t + 1 < NT and u < NT:
            for q in range(8):
                b = JB + q
                pl[t + b // 16].append((b % 16, (lambda u=u, q=q: b_load(u, q))))
    return pl


QRB = 8192 if WLDS else 16384               # staging bytes per wave per round
NBR = QRB // 2048                           # token blocks per staging round
QB = ((NT - 3) % S) * 32768 if WLDS else 0  # WLDS: staging in the token stage of tile NT-3 (free during the tail)


def store_half(hf):
    """BF16 whole-line store of token half hf (EPI=lds): wave-private LDS staging rounds of NBR token blocks."""
    out = []
    for rnd in range(8 // NBR):
        for jb in range(NBR):
            j = 8 * hf + NBR * rnd + jb
            for i in range(4):
                a = 16 * j + 4 * i
                out += [f'v_accvgpr_read_b32 v{TMP + r}, a{a + r}' for r in range(4)]
                out += ['s_nop 1', f'v_cvt_pk_bf16_f32 v{TMP + 4}, v{TMP}, v{TMP + 1}', f'v_cvt_pk_bf16_f32 v{TMP + 5}, v{TMP + 2}, v{TMP + 3}',
                        f'ds_write_b64 v{248 + i}, v[{TMP + 4}:{TMP + 5}] offset:{2048 * jb}']
        out.append('s_waitcnt lgkmcnt(0)')
        for s_ in range(2 * NBR):
            k = s_ % 8
            out.append(f'ds_read_b128 v[{TMP + 8 + 4 * k}:{TMP + 8 + 4 * k + 3}], v252 offset:{1024 * s_}')
            if k == 7:
                out.append('s_waitcnt lgkmcnt(0)')
                for k2 in range(8):
                    ss = s_ - 7 + k2
                    out += [f's_mov_b32 s65, {(128 * hf + 16 * NBR * rnd + 8 * ss) * 2 * M}',
                            f'buffer_store_dwordx4 v[{TMP + 8 + 4 * k2}:{TMP + 8 + 4 * k2 + 3}], v253, s[24:27], s65 offen offset:0{NTS}']
    return out


def epi_setup():
    """EPI=lds address registers: write v248..v251, read v252, global v253 (temporaries v240..v247)."""
    return ['v_lshrrev_b32 v240, 4, v1', 'v_and_b32 v241, 15, v1', f's_lshl_b32 s64, s5, {QRB.bit_length() - 1}', f's_add_u32 s64, s64, {QB}',
            'v_lshlrev_b32 v242, 7, v241', 'v_add_u32 v242, s64, v242', 'v_and_b32 v243, 7, v241',
            'v_lshrrev_b32 v244, 1, v240', 'v_and_b32 v245, 1, v240', 'v_lshlrev_b32 v245, 3, v245'] + \
           sum([[f'v_add_u32 v246, {2 * i}, v244', 'v_xor_b32 v246, v246, v243',
                 f'v_lshl_add_u32 v{248 + i}, v246, 4, v242', f'v_add_u32 v{248 + i}, v{248 + i}, v245'] for i in range(4)], []) + \
           ['v_lshrrev_b32 v246, 3, v1', 'v_and_b32 v247, 7, v1', 'v_xor_b32 v247, v247, v246',
            'v_lshlrev_b32 v252, 7, v246', 'v_lshl_add_u32 v252, v247, 4, v252', 'v_add_u32 v252, s64, v252',
            'v_and_b32 v247, 7, v1', 'v_lshlrev_b32 v247, 4, v247', f's_mov_b32 s39, {2 * M}', 'v_mad_u32_u24 v253, v246, s39, v247']


EPI = opt.get('EPI', 'plain'); NTS = ' nt' if 'STNT' in opt else ''
assert not TAILH or EPI == 'lds'
plans = global_plans()
assert all(len(plans[t]) <= (1 if WLDS else 0) for t in range(NT - TAILH, NT)), 'TAILH tiles must have no loads'
seen = set(); tstart = []; pending = []
PA_END = POS[(NT - 1, 7)] if TAILH else None      # last MFMA block of half 0
for p, (t, j) in enumerate(SEQ):
    b = p
    if t not in seen:
        seen.add(t)
        tstart.append(len(code))
        e(f'/* K tile {t} */')
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: (o[0] == "W" and o[1] <= t and not WLDS) or (o[0] == "C" and o[1] <= t // 2)))})')
    if p + R < len(SEQ):
        u = SEQ[p + R][0]
        if u not in [x[0] for x in SEQ[:p + R]]:      # first read of tile u: B(u) in every wave's LDS
            e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: o[0] == "B" and o[1] <= u))})'); e('s_barrier')
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p, t=t: (o[0] == "T" and o[1] <= p) or (o[0] == "W" and o[1] <= t)))})')
    mine = [f for (blk, f) in plans[t] if blk == j]
    per = -(-len(mine) // 3)
    for i in range(4):
        mfma(p, i)
        if i == 0 and p + R < len(SEQ):
            reads(p + R)
        if i >= 1:
            for f in mine[per * (i - 1):per * i]:
                f()
        if pending:
            for x in pending[:EPK]:
                e(x)
            del pending[:EPK]
    if TAILH and p == PA_END:
        pending = ['s_nop 7'] + epi_setup() + store_half(0)
        EPK = -(-len(pending) // (4 * (len(SEQ) - 1 - p)))
code.extend(pending)

# ------------------------------------------------------------------ fold the steady-state tiles into a loop
FOLD = int(opt.get('FOLD', 0))       # FOLD=U: loop of U tiles over the tiles whose bodies repeat with period U
if FOLD:
    tstart.append(len(code)); U = FOLD
    body = lambda t: code[tstart[t]:tstart[t + 1]]
    norm = lambda x: re.sub(r'(vmcnt|lgkmcnt)\(\d+\)', r'\1(N)', re.sub(r'/\*.*\*/', '', x).split('//')[0]).strip()
    def same(a, b):
        return len(a) == len(b) and all(norm(x) == norm(y) for x, y in zip(a, b))
    F0 = int(opt.get('FOLD0', 0))     # first looped tile (tiles before it stay unrolled)
    nloop = 1
    while F0 + (nloop + 1) * U <= NT and all(same(body(t), body(F0 + (t - F0) % U)) for t in range(F0 + nloop * U, F0 + (nloop + 1) * U)):
        nloop += 1
    assert nloop >= 2, 'nothing to fold'
    loop = [list(body(F0 + t)) for t in range(U)]
    for t in range(F0 + U, F0 + nloop * U):   # keep the smallest (most conservative) wait counts
        for k, (x, y) in enumerate(zip(body(t), loop[(t - F0) % U])):
            mx = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', x); my = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', y)
            if mx and mx != my:
                z = y
                for (kx, vx), (ky, vy) in zip(mx, my):
                    z = z.replace(f'{ky}({vy})', f'{ky}({min(int(vx), int(vy))})')
                loop[(t - F0) % U][k] = z
    tail = code[tstart[F0 + nloop * U]:]
    del code[tstart[F0]:]
    e(f's_mov_b32 s61, {nloop}')
    if 'ALIGN' in opt:
        e('.p2align 6')
    e('label_B16_Loop:')
    for b_ in loop:
        code.extend(b_)
    e('s_sub_u32 s61, s61, 1'); e('s_cmp_eq_u32 s61, 0'); e('s_cbranch_scc0 label_B16_Loop')
    code.extend(tail)
    print('folded', nloop, 'trips of', U, 'tiles from tile', F0, '; tail', NT - F0 - nloop * U, 'tiles')

# ------------------------------------------------------------------ epilogue
e('s_nop 15'); e('s_nop 15')
if EPI == 'plain':   # BF16, 8-byte stores straight from the accumulators (32 bytes per token per instruction group)
    e('v_lshrrev_b32 v240, 4, v1'); e('v_lshlrev_b32 v240, 3, v240'); e('v_and_b32 v241, 15, v1')
    e(f's_mov_b32 s39, {2 * M}'); e('v_mad_u32_u24 v240, v241, s39, v240           // 8(l>>4) + 2M(l&15)')
    for j in range(16):
        e(f's_mov_b32 s64, {j * 16 * 2 * M}')
        for i in range(4):
            a = 16 * j + 4 * i
            for r in range(4):
                e(f'v_accvgpr_read_b32 v{242 + r}, a{a + r}')
            e('s_nop 1')
            e('v_cvt_pk_bf16_f32 v246, v242, v243'); e('v_cvt_pk_bf16_f32 v247, v244, v245')
            e(f'buffer_store_dwordx2 v[246:247], v240, s[24:27], s64 offen offset:{32 * i}{NTS}')
else:   # EPI=lds: whole 128-byte lines. Per token the wave's 64 weights are one line; staged per half (128 tokens,
        # 16 KB per wave in ring stages 0-1, wave-private), 16-byte chunks XOR-swizzled by token; every store writes
        # 8 whole lines (lane l: token 8s + (l>>3), chunk l&7).
    if not TAILH:
        code.extend(epi_setup())
        code.extend(store_half(0))
        e('s_waitcnt lgkmcnt(0)')
    code.extend(store_half(1))
e('s_endpgm')

# ------------------------------------------------------------------ splice
T = open(src).read()
head = T[:T.index('.end_amdgpu_metadata')] + '.end_amdgpu_metadata\n'
name = re.search(r'\.amdhsa_kernel (\S+)', T).group(1)
lds = S * 32768 + (65536 if WLDS else 0)
head = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {lds}', head)
head = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {lds}', head)
head = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 512', head)
head = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 256', head)
head = re.sub(r'\.amdhsa_user_sgpr_count \d+', f'.amdhsa_user_sgpr_count {13 if PRELOAD else 2}', head)
head = re.sub(r'\.amdhsa_user_sgpr_kernarg_preload_length \d+', f'.amdhsa_user_sgpr_kernarg_preload_length {11 if PRELOAD else 0}', head)
out = head + f'{name}:\n' + '\n'.join(code) + '\n'
open(dst, 'w').write(out)
print(dst, dict(S=S, D=D, R=R, NS=NS, JB=JB), 'instructions', sum(1 for c in code if not c.startswith('/*')))
