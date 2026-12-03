#!/usr/bin/env python3
"""big8k persistent kernel (from round8/big16k emitp.py): M=8192 N=8192 K=1280 (hipBLASLt descriptor dims), hand-written MXFP8 GEMM spliced into a
generated TensileLite kernel's header/metadata (launch_bridge maps the kernel arguments by name). From emit16.py.

usage: emitp.py TEMPLATE.s DST.s [KEY=VAL ...]

PyTorch Y[8192,8192] = X[8192,1280] @ W[8192,1280].T; A = weights (M=8192, preshuffled shuffle_weight(16,16)),
B = tokens (N=8192, row-major), BF16 D[m + 8192 n]. Tile MT256x256 (256 weight rows x 256 tokens), 4 waves, wave w owns
weight rows 64w..64w+63 and all 256 tokens (as emit16.py). GRID workgroups each run NTL = 1024 / GRID tiles in a loop:
tile k of workgroup wg is the logical workgroup G = k * GRID + wg of emit16.py's mapping (XCD-contiguous, groups of GM
token tiles x 32 weight tiles). The K stream is continuous across tiles: the next tile's first weight K tiles, token
stages and scales are loaded during the current tile's last K tiles (the load SRDs switch to the next tile's bases;
for the last tile they get num_records 0, so the body is identical for every tile). The first K tile of a tile uses
C = 0 (no accumulator clear). Output: whole 128-byte lines through a wave-private LDS staging area outside the token
ring (QRB bytes per wave per round); TAILH > 0 computes the last TAILH K tiles token half by token half and interleaves
the half-0 store with the half-1 MFMAs; the half-1 store follows the tile's last MFMA.
Every vmcnt / lgkmcnt comes from simulating the issue order of each wave's VMEM ops (loads and stores) and LDS reads.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
M, N, K = int(opt.get('M', 8192)), int(opt.get('N', 8192)), int(opt.get('K', 1280))   # bigstore: shape options (as round8/coverage's copy)
assert M % 256 == 0 and N % 256 == 0 and K % 128 == 0
MT_N, NT_N, KT = M // 256, N // 256, K // 128
S = int(opt.get('S', 4)); D = int(opt.get('D', 2)); R = int(opt.get('R', 3)); NS = int(opt.get('NS', 8))
NW = int(opt.get('NW', 4)); JB = 16 - R
GRID = int(opt.get('GRID', 256)); NTL = MT_N * NT_N // GRID; assert (NTL * GRID == MT_N * NT_N or 'XMAP' in opt or 'DYN' in opt or 'DYNS' in opt) and GRID % 8 == 0
if 'DYN' in opt or 'DYNS' in opt:
    import math as _m
    _ftn = next(f for f in range(1, 9) if (f * K // 128) % 4 == 0)   # tiles per loop body (ring periods of 4 K steps)
    FT_DYN = _ftn
    NTL = int(opt.get('NTLG', 3 * _ftn))   # xcdbal DYN: tiles generated before folding (the loop runs until the queues are empty)
XMAP = [int(x) for x in opt['XMAP'].split(',')] if 'XMAP' in opt else None   # xcdbal: static per-XCD tile counts n_x (XCD x = wg % 8 owns tiles
# sum(n_<x) .. +n_x of the g order; its j-th workgroup (j = wg / 8) runs tiles k * GRID/8 + j < n_x); per-workgroup count and start in s88 / s89
if XMAP:
    assert len(XMAP) == 8 and sum(XMAP) == MT_N * NT_N and (GRID // 8) & (GRID // 8 - 1) == 0
    NTL = int(opt.get('NTLG', 3))   # tiles generated before folding (the loop runs s88 tiles)
GM = int(opt.get('GM', 8)); assert GM & (GM - 1) == 0 and NT_N % GM == 0
TAILH = int(opt.get('TAILH', 2))
MAP = opt.get('MAP', 'xcd')
SNAKE = int(opt.get('SNAKE', 0))   # bigstore k-order-snake: odd tiles of a workgroup run their K tiles in reverse; the token ring keeps the stages shared across the tile boundary
EPOV = int(opt.get('EPOV', 0))   # bigstore epilogue-overlap: the half-1 store of tile k under tile k+1's first 8 MFMA blocks (token half 0 of K step 0)   # bigstore: 'rb' = row-band map (see tile_bases)
HEADH = int(opt.get('HEADH', 0))   # > 0: the previous tile's half-1 store runs under this tile's first HEADH K tiles, token half 0
EPI2 = opt.get('EPI2', '0') == '1'   # wave pairs share LDS staging: every store instruction writes 4 tokens x 256 bytes (2 lines)
DGSTLIN = 'DGSTLIN' in opt   # diagnostic: each store instruction writes 1 KB contiguous (wrong layout)
DGNOSC = 'DGNOSC' in opt; DGNOLD = 'DGNOLD' in opt; DGNOMFMA = 'DGNOMFMA' in opt; DGW2 = 'DGW2' in opt; DGNOST = 'DGNOST' in opt   # diagnostics (wrong output): no per-pair scale loads / no output stores
M0NOP = opt.get('M0NOP', '1') == '1'   # s_nop 0 between the M0 write and each LDS-DMA load (gfx9 hazard; big16k/l512 lack it)
QRB = int(opt.get('QRB', 8192)); NBR = QRB // 2048           # staging bytes per wave per round, token blocks per round
WPOL = {'': '', 'nt': ' nt'}[opt.get('WPOL', 'nt')]
POLS = {'1': ' nt', '0': '', 'sc1': ' sc1', 'sc0': ' sc0', 'ntsc1': ' nt sc1', 'sc0sc1': ' sc0 sc1', 'ntsc0': ' nt sc0', 'ntsc0sc1': ' nt sc0 sc1'}
NTS = POLS[opt.get('STNT', '1')]   # output store cache policy
HPOL = [POLS[opt.get('H0POL', opt.get('STNT', '1'))], POLS[opt.get('H1POL', opt.get('STNT', '1'))]]   # bigstore: per token-half store policy
DGNOH = [f'DGNOH{h}' in opt for h in range(2)]   # bigstore diagnostic (wrong output): token half h not stored
assert NW >= D + 1 and NS >= R + 2 and NW <= 4 and S >= 3 and NS * 8 <= 64 and TAILH <= min(S - 1, NW - D) and HEADH <= min(S - 1, NW - D)   # tail/head steps keep their buffers until both halves ran
# ------------------------------------------------------------------ registers
VW = 16                                     # weight buffers v[16 + 32b : +31]
VT = 144                                    # token ring v[144 + 8s : +7]
VS = 208                                    # scale buffers: pair p -> v[208 + 10(p%2)]
VR = 228                                    # LDS read bases v[VR + 2st + h]
TA = 6                                      # epilogue: acc-read / cvt temporaries v6..v11
TQ0, KQ0 = 236, 1                           # half-0 store (during the tail): ds_read buffer v[236:239]
KQ1 = 8                                     # half-1 store (after the tile): ds_read buffer = the weight buffer of the
                                            # tile's K step KT-2 (free after the last MFMA; big16k used v[80:111], which
                                            # holds the next tile's first weights when KT % NW != 0)
assert VT + 8 * NS <= VS and VR + 2 * S <= 240 and 256 % NS == 0
SW_OFF, SQ_OFF, SG_OFF = 40, 44, 52
QB = S * 32768                              # staging area (outside the token ring)
SBL = opt.get('SBL', '0') == '1'           # bigload scales-through-lds (token scales shared by the 4 waves through LDS, FlyDSL-style)
RL = opt.get('RL', '0') == '1'   # bigload: staging reads into the converted accumulators, stores one round later
AW = opt.get('AW', '0') == '1'   # bigload weights-in-agprs: weights a[128:255], token-half-1 accumulators v[16:143] (half-1 epilogue without v_accvgpr_read)
SBUF = QB + 4 * QRB                         # SBL: 2 x 2 KB token-scale buffers after the staging area
LDS = QB + 4 * QRB + (4096 if SBL else 0)
DYNS = 'DYNS' in opt   # xcdbal: queue words through scalar atomics (wave 0 only; lgkmcnt, so a slow atomic does not hold the in-order vmcnt of the loads)
DYN = 'DYN' in opt or DYNS   # xcdbal dynamic-tile-queues: per-group (wg % 8) tile queues, owners from the front, other groups steal from the back
if DYN:
    NQ = MT_N * NT_N // 8; PCL = GRID // 8   # tiles per queue; tiles 0..PCL-1 of each queue are tile 0 of its PCL workgroups
    TB1 = int(opt.get('TB1', 4 if DYNS else 2)); TB2 = TB1 + 1; TBB = TB2 + 1   # K steps: owner result / steal result / tile bases of the next tile
    DYNP = 'DYNP' in opt   # xcdbal: steal attempts pipelined over K steps (one SMEM atomic per step, checked one step later) instead of a blocking loop
    if DYNP:
        TB2 = TB1 + 8; TBB = TB2 + 1   # TB1+1..TB1+7: steal results / next attempts; TB2: LDS broadcast; TB2+1: next tile bases
        assert TB2 + 1 < KT - S + 1 and TB2 + 1 < KT - D, ('DYNP needs more K tiles per tile', KT)
    DSTEPS = [0] + (list(range(TB1, TB2 + 2)) if DYNP else [TB1, TB2, TBB])
    assert (MT_N * NT_N) % 8 == 0 and GRID % 8 == 0 and TB1 >= 1 and TBB < KT - S + 1 and TBB < KT - D and (2 * TBB < KT or 'DYNP' in opt)
    TK = LDS; LDS += 64                     # ticket broadcast: wave w writes TK + 4w, every wave reads TK
DYNH = int(opt.get('DYNH', 0)); BMAX = 2 * DYNH if 'DYNB' in opt else 0   # xcdbal half-tile-tail: the last DYNH tiles of every queue are 2 half pieces each (256 weights x 128 tokens, token window
# shifted by 128 h; second loop body with token blocks 0..7 only); queue entries e < NQ - DYNH full tiles, then halves
if DYNH:
    assert DYNS and NQ - DYNH >= PCL and not HEADH and not EPOV and not RL and TAILH
    NQE = NQ + DYNH
    NTL = 7; TYPES = [0, 0, 1, 1, 0, 1, 0, 0]   # generated tiles (+ phantom): every transition F->F, F->H, H->H, H->F occurs before folding
else:
    NQE = NQ if DYN else 0
    TYPES = [0] * (NTL + 1)
assert LDS <= 163840, LDS


def tile_seq(k):
    if TYPES[k] == 1:   # half piece: token blocks 0..7 (the window's first 128 tokens), no token-half tail split
        return [(k, t, j) for t in range(KT) for j in range(8)]
    q = [(k, t, j) for hf in range(2) for t in range(HEADH) for j in range(8 * hf, 8 * hf + 8)]
    q += [(k, t, j) for t in range(HEADH, KT - TAILH) for j in range(16)]
    q += [(k, t, j) for hf in range(2) for t in range(KT - TAILH, KT) for j in range(8 * hf, 8 * hf + 8)]
    return q


SEQ = sum((tile_seq(k) for k in range(NTL + 1)), [])   # + a phantom tile NTL for the reads ahead
POS = {b: p for p, b in enumerate(SEQ)}
NP_REAL = len(SEQ) - len(tile_seq(NTL))
step = lambda b: b[0] * KT + b[1]
FIRST, LAST = {}, {}
for p_, b_ in enumerate(SEQ):
    FIRST.setdefault(step(b_), p_); LAST[step(b_)] = p_
code = []
e = code.append
rev = lambda u: SNAKE and (u // KT) % 2 == 1          # global step u belongs to a reversed tile
kt = lambda u: KT - 1 - u % KT if rev(u) else u % KT    # K tile of global step u
NU = (NTL + 1) * KT
STG, BL, LOADS = {}, {}, set()   # token ring stage of step u, step whose token copy brought the data, steps with a token copy
if SNAKE:
    assert KT % 2 == 0 and MAP == 'xcd'
    for wg_ in range(GRID):   # every workgroup keeps its token tile for all its tiles (the weight-sharing map)
        nts = set()
        for k_ in range(NTL):
            G_ = k_ * GRID + wg_; g_ = (G_ % 8) * (MT_N * NT_N // 8) + G_ // 8; GS_ = GM * MT_N
            nts.add((g_ // GS_) * GM + (g_ % GS_) % GM)
        assert len(nts) == 1, ('token tile changes', wg_)
    slots, ldr = [None] * S, [None] * S
    def _nxt(c, v):
        return next((x for x in range(v + 1, NU + 2 * KT) if kt(x) == c), 10 ** 9)
    for v in range(NU):
        if kt(v) in slots:
            i_ = slots.index(kt(v))
        else:
            busy = {kt(x) for x in range(max(0, v - S + 1), v)}
            cand = sorted((i_ for i_, c in enumerate(slots) if c not in busy), key=lambda i_: (-(_nxt(slots[i_], v) if slots[i_] is not None else 10 ** 10), i_))
            i_ = cand[0]; slots[i_] = kt(v); ldr[i_] = v; LOADS.add(v)
        STG[v] = i_; BL[v] = ldr[i_]
    assert all(v in LOADS for v in range(S)) and all(STG[v] == v for v in range(S)), 'prologue must load the first S steps into stages 0..S-1'
    for v in range(2 * KT, NTL * KT):   # period of 2 tiles (loop body FT=2)
        assert STG[v] == STG[v - 2 * KT] and ((v in LOADS) == (v - 2 * KT in LOADS) or v - 2 * KT < KT), ('snake ring not periodic', v)
else:
    for v in range(NU):
        STG[v] = v % S; BL[v] = v; LOADS.add(v)


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, tag):
        self.seq.append(tag)
    def cnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(o)), default=-1)
        if last < 0 and (DGNOLD or 'DGNOW' in opt or 'DGNOB' in opt or DGSKIPB):
            return 63
        assert last >= 0, 'waiting for an op that was never issued'
        return len(self.seq) - 1 - last


vm, lg = Sim(), Sim()


def w_load(u, i, h):
    if DGNOLD or 'DGNOW' in opt:   # diagnostic: no loads
        return
    if u % KT == 0 and i == 0 and h == 0:
        if rev(u):
            e(f's_add_u32 s8, s70, {4096 * (KT // 2 - 1)}              // weights: next tile (reversed K order)'); e('s_addc_u32 s9, s71, 0'); e('s_mov_b32 s10, s73')
        else:
            e('s_mov_b64 s[8:9], s[70:71]               // weights: next tile'); e('s_mov_b32 s10, s73')
    b = VW + 32 * (u % NW) + 8 * i + 4 * h
    for _ in range(2 if DGW2 else 1):   # DGW2 (diagnostic, correct output): every weight load issued twice
        e(f'buffer_load_dwordx4 {wreg(b, 4)}, v2, s[8:11], s{SW_OFF + i} offen offset:{2048 * (kt(u) % 2) + 1024 * h}{WPOL}   // W({u}) K tile {kt(u)} i{i} h{h}')
        vm.issue(('W', u))
    if i == 3 and h == 1 and u % 2 == 1:
        if rev(u):
            e('s_sub_u32 s8, s8, 4096'); e('s_subb_u32 s9, s9, 0')
        else:
            e('s_add_u32 s8, s8, 4096'); e('s_addc_u32 s9, s9, 0')


PF = int(opt.get('PF', 0))   # bigload next-weight-tile L2 prefetch: PF 1 KB loads per wave per K step in the tile's first PFS K steps
PFS = int(opt.get('PFS', 5))   # (each of the 8 workgroups sharing the next weight tile touches its 1/8 slice: 64 K / 8 bytes per wave)
assert PFS <= KT - 3, 'prefetch destination v6..v9 must be free before the half-0 epilogue (covered by the wait for W(KT-1))'


def pf_load(u, n):
    t = u % KT
    if t == 0 and n == 0:
        e('s_add_u32 s88, s70, s93                    // PF: next tile, wave block + this workgroup slice'); e('s_addc_u32 s89, s71, 0'); e('s_mov_b32 s90, s73')
    off = (t * PF + n) * 1024
    assert off + 1024 <= 64 * K // 8, 'prefetch exceeds the slice'
    e(f's_mov_b32 s92, {off}')
    e('buffer_load_dwordx4 v[6:9], v2, s[88:91], s92 offen offset:0   // PF next weight tile')
    vm.issue(('P',))


DGSKIPB = int(opt.get('DGSKIPB', 0))   # bigstore diagnostic (wrong output): the token copies of each tile's first DGSKIPB K steps are not issued (tile 0 too)


def b_load(u, q):
    if DGNOLD or 'DGNOB' in opt:   # diagnostic: no loads
        return
    if DGSKIPB and u % KT < DGSKIPB and u >= S - 1:
        if u % KT == 0 and q == 0:
            e('s_mov_b64 s[12:13], s[74:75]             // tokens: next tile'); e('s_mov_b32 s14, s73')
        if q == 7:
            e('s_add_u32 s12, s12, 128'); e('s_addc_u32 s13, s13, 0')
        return
    if SNAKE:   # token tile constant per workgroup: absolute column of K tile kt(u); s14 stays -1 (phantom-tile copies never issued)
        if u not in LOADS:
            return
        if q == 0:
            e(f's_add_u32 s12, s82, {128 * kt(u)}               // tokens: K tile {kt(u)}'); e('s_addc_u32 s13, s83, 0')
    elif u % KT == 0 and q == 0:
        e('s_mov_b64 s[12:13], s[74:75]             // tokens: next tile'); e(f's_mov_b32 s14, {"s72" if DYNH else "s73"}')
    e(f's_add_u32 m0, s60, {STG[u] * 32768 + 1024 * q}')
    if M0NOP:
        e('s_nop 0                                    // SALU M0 write -> LDS DMA: 1 wait state (LLVM ReadM0LdsDma hazard)')
    e(f'buffer_load_dwordx4 v{3 + (q & 1)}, s[12:15], s{SQ_OFF + q} offen offset:0 lds   // B({u}) q{q}')
    vm.issue(('B', u))
    if q == 7 and not SNAKE:
        e('s_add_u32 s12, s12, 128'); e('s_addc_u32 s13, s13, 0')


def sc_load(p, k):
    if DGNOLD:   # diagnostic: no loads
        return
    if DGNOSC and p % (KT // 2) != 0:   # diagnostic: only each tile's first scale pair is loaded (wrong output)
        return
    if p % (KT // 2) == 0 and k == 0:
        if rev(2 * p):
            e(f's_add_u32 s16, s76, {256 * (KT // 2 - 1)}             // scales: next tile (reversed K order)'); e('s_addc_u32 s17, s77, 0'); e('s_mov_b32 s18, s73')
            e(f's_add_u32 s20, s78, {256 * (KT // 2 - 1)}'); e('s_addc_u32 s21, s79, 0'); e('s_mov_b32 s22, s73')
        else:
            e('s_mov_b64 s[16:17], s[76:77]             // scales: next tile'); e('s_mov_b32 s18, s73')
            e('s_mov_b64 s[20:21], s[78:79]'); e(f's_mov_b32 s22, {"s97" if DYNH else "s73"}')
    b = VS + 10 * (p % 2) + k
    if SBL and k >= 2:   # bigload scales-through-lds: wave w copies token-scale groups 2w, 2w+1 of the pair into LDS (LDS-DMA, 256 B each)
        t_ = k - 2
        if t_ < 2:
            e(f's_add_u32 m0, s96, {(p % 2) * 2048 + t_ * 256}'); e('s_nop 0')
            e(f'buffer_load_dword v14, s[20:23], s{94 + t_} offen offset:0 lds   // SB pair {p} g{2}w+{t_} -> LDS')
            vm.issue(('SB', p))
    elif k < 2:
        e(f'buffer_load_dword v{b}, v14, s[16:19], s{SG_OFF + k} offen offset:0   // SA pair {p} g{k}')
    else:
        e(f'buffer_load_dword v{b}, v14, s[20:23], s{SG_OFF + k - 2} offen offset:0   // SB pair {p} g{k - 2}')
    if not (SBL and k >= 2):
        vm.issue(('C', p))
    if k == 9:
        if rev(2 * p):
            e('s_sub_u32 s16, s16, 256'); e('s_subb_u32 s17, s17, 0')
            e('s_sub_u32 s20, s20, 256'); e('s_subb_u32 s21, s21, 0')
        else:
            e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
            e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def sb_reads(q):   # bigload SBL: every wave reads the pair's 8 token-scale groups from LDS into its scale VGPRs
    for g in range(0, 8, 2):
        d = VS + 10 * (q % 2) + 2 + g
        e(f'ds_read2st64_b32 v[{d}:{d + 1}], v15 offset0:{8 * (q % 2) + g} offset1:{8 * (q % 2) + g + 1}   // SB pair {q} g{g},{g + 1}')
        lg.issue(('SR', q))


def reads(p):
    k, t, j = SEQ[p]; st = STG[step(SEQ[p])]; sl = VT + 8 * (p % NS)
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VR + 2 * st + h} offset:{2048 * j}   // T({k},{t},{j}) h{h}')
        lg.issue(('T', p))


def wreg(b, n):   # weight buffer register range (VGPR v[b..], or with AW the AGPR a[b - VW + 128..])
    return f'a[{b - VW + 128}:{b - VW + 128 + n - 1}]' if AW else f'v[{b}:{b + n - 1}]'


def accreg(a, n=4):   # accumulator range: a[a..] (with AW, token half 1 (a >= 128) in v[VW + a - 128..])
    return f'v[{VW + a - 128}:{VW + a - 128 + n - 1}]' if AW and a >= 128 else f'a[{a}:{a + n - 1}]'


def mfma(p, i):
    k, t, j = SEQ[p]; u = step(SEQ[p])
    a = 16 * j + 4 * i; w = VW + 32 * (u % NW) + 8 * i; sl = VT + 8 * (p % NS); sc = VS + 10 * ((u // 2) % 2)
    c = '0' if t == 0 else accreg(a)
    if DGNOMFMA:   # diagnostic (wrong output): no MFMAs, data movement only
        return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 {accreg(a)}, {wreg(w, 8)}, v[{sl}:{sl + 7}], {c}, '
      f'v{sc + (i >> 1)}, v{sc + 2 + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{kt(u) & 1},{kt(u) & 1}] cbsz:0 blgp:0')


def tile_bases(cnt):
    """SRD bases of logical workgroup G = s[cnt] * GRID + wg into s70..s81; s73 = num_records (0 past the last tile)."""
    GS = GM * MT_N; MAG = -(-(1 << 32) // GS); lg2 = GM.bit_length() - 1
    out = [f's_mul_i32 s64, s{cnt}, {GRID}', 's_add_u32 s64, s64, s2                 // G',
           *([] if 'NOXCD' in opt else ['s_and_b32 s65, s64, 7', 's_lshr_b32 s64, s64, 3', f's_mul_i32 s65, s65, {MT_N * NT_N // 8}', 's_add_u32 s64, s64, s65   // g'])] if not XMAP else \
          [f's_mul_i32 s64, s{cnt}, {GRID // 8}', 's_lshr_b32 s65, s2, 3', 's_add_u32 s64, s64, s65', 's_add_u32 s64, s64, s89   // g (XMAP)']
    if DYN:
        out = ['s_mov_b32 s64, s90                         // g (DYN ticket)'] if not DYNH else \
              ['s_and_b32 s64, s90, 0xfffff                // g (DYNH ticket: g | type << 30 | h << 29)', 's_bfe_u32 s88, s90, 0x1001e   // next piece type',
               's_bfe_u32 s67, s90, 0x1001d                // h']
    out += [
           f's_mov_b32 s65, {MAG}', 's_mul_hi_u32 s66, s64, s65                 // grp',
           f's_mul_i32 s65, s66, {GS}', 's_sub_u32 s64, s64, s65                    // r',
           f's_and_b32 s65, s64, {GM - 1}', f's_lshl_b32 s66, s66, {lg2}', 's_add_u32 s63, s66, s65   // nt',
           f's_lshr_b32 s62, s64, {lg2}                // mt',
           *([f's_cmp_lt_u32 s{cnt}, {"s88" if XMAP else NTL}'] if not DYN else ['s_cmp_lg_u32 s90, -1']), 's_cselect_b32 s73, -1, 0         // num_records (0: no such tile)']
    if MAP == 'rb':   # bigstore row-band map: XCD x owns weight tiles WPX*x.., tile period k covers token tiles TPP*k..; all XCDs write the same token rows at once
        WPX = MT_N // 8; TPP = 32 // WPX; lw = WPX.bit_length() - 1; lt = TPP.bit_length() - 1
        assert WPX * 8 == MT_N and WPX * TPP == 32 and NTL * TPP == NT_N
        out = [f's_and_b32 s65, s2, 7', f's_lshr_b32 s66, s2, 3', f's_lshr_b32 s62, s66, {lt}', f's_lshl_b32 s65, s65, {lw}',
               's_add_u32 s62, s62, s65                    // mt = WPX x + i / TPP', f's_and_b32 s63, s66, {TPP - 1}',
               f's_lshl_b32 s64, s{cnt}, {lt}', 's_add_u32 s63, s63, s64                    // nt = TPP k + i % TPP',
               f's_cmp_lt_u32 s{cnt}, {NTL}', 's_cselect_b32 s73, -1, 0         // num_records (0: no such tile)']
    if 'DGSAME' in opt:   # bigload diagnostic (wrong output): every workgroup of an XCD reads the same weight and token tiles (L2-resident inputs)
        out += ['s_and_b32 s62, s2, 7', 's_and_b32 s63, s2, 7']
    def add64(dst, lo, terms):
        r = []
        for k_, x in enumerate(terms):
            r.append(x if k_ == 0 else x.replace('s64', 's65', 1))
            if k_:
                r.append('s_add_u32 s64, s64, s65')
        return r + [f's_add_u32 s{dst}, s{lo}, s64', f's_addc_u32 s{dst + 1}, s{lo + 1}, 0']
    out += add64(70, 28, [f's_mul_i32 s64, s62, {16 * 16 * K}', f's_mul_i32 s64, s5, {4 * 16 * K}'])
    if DYNH:   # token / token-scale / output bases + 128 h tokens; token SRDs clamp at the end of X / SX (the window may pass it)
        out += add64(74, 32, [f's_mul_i32 s64, s63, {256 * K}', f's_mul_i32 s64, s67, {128 * K}'])
        out += [f's_sub_u32 s72, {N * K}, s64            // token SRD num_records']
        out += add64(76, 30, [f's_mul_i32 s64, s62, {8 * K}', f's_mul_i32 s64, s5, {2 * K}'])
        out += add64(78, 34, [f's_mul_i32 s64, s63, {8 * K}', f's_mul_i32 s64, s67, {4 * K}'])
        out += [f's_sub_u32 s97, {N * K // 32}, s64      // token-scale SRD num_records', 's_cmp_eq_u32 s73, 0', 's_cselect_b32 s72, 0, s72', 's_cselect_b32 s97, 0, s97']
    else:
        out += add64(74, 32, [f's_mul_i32 s64, s63, {256 * K}'])
        out += add64(76, 30, [f's_mul_i32 s64, s62, {8 * K}', f's_mul_i32 s64, s5, {2 * K}'])
        out += add64(78, 34, [f's_mul_i32 s64, s63, {8 * K}'])
    if EPI2:   # wave pair p = w >> 1 stores rows 128p..128p+127; the odd wave stores tokens 32..63 of each 64-token round
        out += ['s_lshr_b32 s67, s5, 1', 's_and_b32 s68, s5, 1']
        out += add64(80, 36, ['s_lshl_b32 s64, s62, 9', 's_lshl_b32 s64, s67, 8', f's_mul_i32 s64, s63, {256 * M * 2}', f's_mul_i32 s64, s68, {32 * M * 2}'])
    else:
        out += add64(80, 36, ['s_lshl_b32 s64, s62, 9', 's_lshl_b32 s64, s5, 7', f's_mul_i32 s64, s63, {256 * M * 2}'] + ([f's_mul_i32 s64, s67, {128 * M * 2}'] if DYNH else []))
    return out


# ------------------------------------------------------------------ prologue
TS = 'TS' in opt   # xcdbal diagnostic (wrong output in 48 bytes per wave): per-wave start/end s_memrealtime + s_memtime, XCC_ID, HW_ID, wg
if 'XEXIT' in opt:   # xcdbal diagnostic: workgroups >= XEXIT exit at once (launch grid > XEXIT shifts the wg -> XCC round-robin start of the next launch)
    e(f"s_cmp_ge_u32 s2, {opt['XEXIT']}"); e('s_cbranch_scc0 label_NoExit'); e('s_endpgm'); e('label_NoExit:')
if TS:
    e('s_memrealtime s[98:99]                          // TS: start (100 MHz)'); e('s_memtime s[100:101]                            // TS: start (shader clock)')
e('s_load_dwordx8 s[28:35], s[0:1], 32               // A, MXSA, B, MXSB')
e('s_load_dwordx2 s[36:37], s[0:1], 144              // D')
e('v_readfirstlane_b32 s5, v0')
e('s_lshr_b32 s5, s5, 6                               // wave w')
e('v_and_b32 v1, 63, v0                               // l')
e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1')
e('v_lshlrev_b32 v2, 8, v20'); e('v_lshl_add_u32 v2, v21, 4, v2   // W lane: 256(l>>4) + 16(l&15)')
e('v_lshlrev_b32 v14, 2, v1                           // scale lane: 4l')
e('v_lshrrev_b32 v22, 3, v1'); e('s_lshl_b32 s38, s5, 6'); e('v_add_u32 v22, s38, v22')
e(f's_mov_b32 s39, {K}'); e('v_mul_lo_u32 v22, s39, v22'); e('v_and_b32 v23, 7, v1')
e('v_xor_b32 v24, v23, v20'); e('v_lshl_add_u32 v3, v24, 4, v22')
e('v_add_u32 v25, 4, v20'); e('v_xor_b32 v24, v23, v25'); e('v_lshl_add_u32 v4, v24, 4, v22')
e('v_lshrrev_b32 v26, 1, v1'); e('v_and_b32 v26, 7, v26'); e('v_lshlrev_b32 v27, 7, v21')
for h in range(2):
    e(f'v_add_u32 v28, {4 * h}, v20'); e('v_xor_b32 v28, v28, v26'); e(f'v_lshl_add_u32 v{VR + h}, v28, 4, v27')
for st in range(1, S):
    for h in range(2):
        e(f'v_add_u32 v{VR + 2 * st + h}, {st * 32768}, v{VR + h}')
for i in range(4):
    e(f's_mov_b32 s{SW_OFF + i}, {i * 16 * K}')
for q in range(8):
    e(f's_mov_b32 s{SQ_OFF + q}, {q * 8 * K}')
for g in range(8):
    e(f's_mov_b32 s{SG_OFF + g}, {g * K}')
e('s_lshl_b32 s60, s5, 13                             // DTL LDS wave base 8192w')
# epilogue address registers: write v248..v251, read v252, global v253 (temporaries v240..v247)
for x in ['v_lshrrev_b32 v240, 4, v1', 'v_and_b32 v241, 15, v1', f's_lshl_b32 s64, s5, {QRB.bit_length() - 1}', f's_add_u32 s64, s64, {QB}',
          'v_lshlrev_b32 v242, 7, v241', 'v_add_u32 v242, s64, v242', 'v_and_b32 v243, 7, v241',
          'v_lshrrev_b32 v244, 1, v240', 'v_and_b32 v245, 1, v240', 'v_lshlrev_b32 v245, 3, v245'] + \
        sum([[f'v_add_u32 v246, {2 * i}, v244', 'v_xor_b32 v246, v246, v243',
              f'v_lshl_add_u32 v{248 + i}, v246, 4, v242', f'v_add_u32 v{248 + i}, v{248 + i}, v245'] for i in range(4)], []) + \
        ['v_lshrrev_b32 v246, 3, v1', 'v_and_b32 v247, 7, v1', 'v_xor_b32 v247, v247, v246',
         'v_lshlrev_b32 v252, 7, v246', 'v_lshl_add_u32 v252, v247, 4, v252', 'v_add_u32 v252, s64, v252',
         'v_and_b32 v247, 7, v1', 'v_lshlrev_b32 v247, 4, v247', f's_mov_b32 s39, {128 if DGSTLIN else 2 * M}', 'v_mad_u32_u24 v253, v246, s39, v247']:
    e(x)
if EPI2:   # pair staging base QB + (w>>1) 16 KB: token row 256 bytes = [wave 2p rows | wave 2p+1 rows], 16-byte chunks XOR (t & 7)
    for x in ['s_lshr_b32 s64, s5, 1', 's_lshl_b32 s64, s64, 14', f's_add_u32 s64, s64, {QB}', 's_and_b32 s65, s5, 1', 's_lshl_b32 s66, s65, 7',
              'v_lshlrev_b32 v242, 8, v241', 'v_add_u32 v242, s64, v242', 'v_add_u32 v242, s66, v242'] + \
            sum([[f'v_add_u32 v246, {2 * i}, v244', 'v_xor_b32 v246, v246, v243',
                  f'v_lshl_add_u32 v{248 + i}, v246, 4, v242', f'v_add_u32 v{248 + i}, v{248 + i}, v245'] for i in range(4)], []) + \
            ['s_lshl_b32 s66, s65, 13', 's_add_u32 s64, s64, s66                     // + 32 tokens x 256 B for the odd wave',
             'v_lshrrev_b32 v246, 4, v1', 'v_and_b32 v247, 15, v1', 'v_lshrrev_b32 v244, 3, v247', 'v_and_b32 v243, 7, v247',
             'v_lshlrev_b32 v240, 8, v246', 'v_lshl_add_u32 v240, v244, 7, v240', 'v_add_u32 v240, s64, v240',
             'v_xor_b32 v241, v243, v246', 'v_lshl_add_u32 v252, v241, 4, v240',
             'v_add_u32 v245, 4, v246', 'v_xor_b32 v241, v243, v245', 'v_lshl_add_u32 v254, v241, 4, v240',
             'v_lshlrev_b32 v247, 4, v247', f's_mov_b32 s39, {2 * M}', 'v_mad_u32_u24 v253, v246, s39, v247']:
        e(x)
DGSTPAT = int(opt.get('DGSTPAT', 0))   # diagnostic (wrong layout): store lanes cover DGSTPAT contiguous 128-byte lines per token
if DGSTPAT:
    sh = (8 * DGSTPAT).bit_length() - 1
    e(f'v_lshrrev_b32 v246, {sh}, v1'); e(f'v_and_b32 v247, {8 * DGSTPAT - 1}, v1'); e('v_lshlrev_b32 v247, 4, v247')
    e(f's_mov_b32 s39, {2 * M}'); e('v_mad_u32_u24 v253, v246, s39, v247')
e('s_waitcnt lgkmcnt(0)')
if 'DGHALF' in opt:   # diagnostic: workgroups on XCDs 4-7 exit at once (only half of the CUs work)
    e(f"s_and_b32 s64, s2, {opt.get('HALFMASK', '4')}"); e('s_cmp_eq_u32 s64, 0'); e('s_cbranch_scc1 label_Work'); e('s_endpgm'); e('label_Work:')
DLY = int(opt.get('DLY', 0))   # diagnostic/desync: workgroups on XCDs 4-7 (wg % 8 >= 4) sleep DLY x 64 cycles before their first load
if DLY:
    e(f"s_and_b32 s64, s2, {opt.get('DLYMASK', '4')}"); e('s_cmp_eq_u32 s64, 0'); e('s_cbranch_scc1 label_NoDelay')   # bigstore: DLYMASK=8 -> alternate workgroups within each XCD
    e(f's_mov_b32 s64, {-(-DLY // 64)}')
    e('label_DelayLoop:'); e('s_sleep 63'); e('s_sub_u32 s64, s64, 1'); e('s_cmp_eq_u32 s64, 0'); e('s_cbranch_scc0 label_DelayLoop')
    e('label_NoDelay:')
if XMAP:   # s88 = tiles of this workgroup, s89 = first g of its XCD
    st_ = [sum(XMAP[:x]) for x in range(8)]
    if 'XMAPXCC' in opt:   # diagnostic: counts per physical XCC (correct only while every XCC gets exactly GRID/8 workgroups)
        e('s_getreg_b32 s64, hwreg(HW_REG_XCC_ID)'); e('s_and_b32 s64, s64, 7              // physical XCC')
    else:
        e('s_and_b32 s64, s2, 7                              // group wg % 8 (one XCC; a bijection for any placement)')
    e(f's_mov_b32 s88, {XMAP[0]}'); e('s_mov_b32 s89, 0')
    for x in range(1, 8):
        e(f's_cmp_eq_u32 s64, {x}'); e(f's_cselect_b32 s88, {XMAP[x]}, s88'); e(f's_cselect_b32 s89, {st_[x]}, s89')
    e('s_lshr_b32 s65, s2, 3'); e('s_sub_u32 s88, s88, s65'); e(f's_add_u32 s88, s88, {GRID // 8 - 1}'); e(f's_lshr_b32 s88, s88, {(GRID // 8).bit_length() - 1}   // ceil((n_x - j) / (GRID/8))')
if DYN:
    assert not SNAKE and not XMAP and not HEADH and not EPOV and not int(opt.get('PRE', 0)) and not PF
    e('s_load_dwordx2 s[84:85], s[0:1], 96              // DYN: AddressFlags = queue words (8 x {front, back} u32 pairs, done counter at 64)')
    e('s_mov_b32 s86, -1'); e('s_mov_b32 s87, 0x20000')
    e('s_and_b32 s89, s2, 7                              // DYN: group x (queue)')
    e('s_lshl_b32 s92, s89, 3'); e('s_lshl_b32 s93, s5, 3'); e('s_add_u32 s93, s93, 512           // DYN: dummy word of wave w')
    e('s_cmp_eq_u32 s5, 0'); e('s_cselect_b32 s92, s92, s93                // DYN: owner-attempt word (wave 0: queue x; others: dummy)')
    e(f's_mul_i32 s90, s89, {NQ}'); e('s_lshr_b32 s64, s2, 3'); e('s_add_u32 s90, s90, s64             // DYN: tile 0 = queue x entry wg / 8'); e('s_mov_b32 s69, 0')
    e('s_waitcnt lgkmcnt(0)')
e('s_mov_b32 s61, 0                                  // tile counter k')
for x in tile_bases(61):
    e(x)
for b in (8, 12, 16, 20, 24):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
if SNAKE:
    e('s_mov_b64 s[82:83], s[74:75]                   // token tile base of this workgroup (the same for all its tiles; the phantom tile may differ)')
if PF:
    e('s_mov_b32 s91, 0x20000'); e('s_lshr_b32 s93, s2, 3'); e('s_and_b32 s93, s93, 7'); e(f's_mul_i32 s93, s93, {64 * K // 8}   // PF slice of this workgroup among the 8 sharing a weight tile')
if HEADH or EPOV:
    e('s_mov_b32 s87, 0x20000'); e('s_mov_b32 s86, 0                                  // tile -1: no stores')
if SBL:
    e(f's_lshl_b32 s94, s5, 1'); e(f's_mul_i32 s94, s94, {K}'); e(f's_add_u32 s95, s94, {K}               // SBL: token-scale groups 2w, 2w+1')
    e(f's_lshl_b32 s96, s5, 9'); e(f's_add_u32 s96, s96, {SBUF}             // SBL: LDS scale buffer + 512 w')
    e(f'v_mov_b32 v15, {SBUF}'); e('v_add_u32 v15, v15, v14                         // SBL: scale read address SBUF + 4 lane')
for k_ in range(10):
    sc_load(0, k_)
for u in range(D):
    for i in range(4):
        for h in range(2):
            w_load(u, i, h)
for u in range(S if SNAKE else S - 1):
    for q in range(8):
        b_load(u, q)
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("B", 0)))})'); e('s_barrier')
if SBL:
    sb_reads(0)
for b in range(R):
    reads(b)


# ------------------------------------------------------------------ load plan (by global step)
def plan(u0):
    """VMEM ops issued in step u0 at block j: W(u0+D) blocks 0..7, scales of pair u0/2+1 (u0 even) blocks 8..12,
    B(u0+S-1) after the barrier (blocks JB..15)."""
    ops = []
    u = u0 + D
    for i in range(4):
        for h in range(2):
            ops.append((2 * i + h, (lambda u=u, i=i, h=h: w_load(u, i, h))))
    if u0 % 2 == 0:
        for k_ in range(10):
            ops.append((8 + k_ // 2, (lambda p=u0 // 2 + 1, k_=k_: sc_load(p, k_))))
    if PF and u0 % KT < PFS:
        for n_ in range(PF):
            ops.append((4 + n_, (lambda u=u0, n_=n_: pf_load(u, n_))))
    u = u0 + S - 1
    if SNAKE and (u < S or u not in LOADS):
        return ops
    for q in range(8):   # bigload BSP: the first BSP copies after the barrier (blocks JB..15), the rest spread over the next step's blocks 0..12 (block 16 + b)
        blk = JB + (q * R) // BSP if q < BSP else 16 + ((q - BSP) * BSPW) // (8 - BSP)
        ops.append((blk, (lambda u=u, q=q: b_load(u, q))))
    return ops


BSP = int(opt.get('BSP', 8)); BSPW = int(opt.get('BSPW', 13))
assert 1 <= BSP <= 8 and (BSP == 8 or SNAKE), 'BSP < 8: token copies cross into the next step (needs the snake: no copies cross a tile boundary)'


PRE = int(opt.get('PRE', 0))   # bigstore: the next tile's first-step loads (weights, scales, token stage) issued before the half-1 store burst


def store_half_rl(hf, k, srd=24):
    """bigload RL: per staging round r: conversion (CVP batches) -> staging reads into the round's own (converted, now dead)
    accumulator registers -> after the NEXT round's conversion: wait for these reads only, stores. No separate store buffer."""
    OUTS = [10, 244, 246, 12, 254][:CVP]; INS = [TA, 240]; vacc = AW and hf == 1
    conv, rd, st = [], [], []
    for rnd in range(8 // NBR):
        gs = [(16 * (8 * hf + NBR * rnd + jb) + 4 * i, i, jb) for jb in range(NBR) for i in range(4)]
        c_ = []
        for k_ in range(len(gs) + 1):
            if k_ < len(gs) and not vacc:
                c_ += [(f'v_accvgpr_read_b32 v{INS[k_ % 2] + r}, a{gs[k_][0] + r}', None) for r in range(4)]
            if 0 <= k_ - 1 < len(gs):
                g = k_ - 1; i0 = INS[g % 2] if not vacc else VW + gs[g][0] - 128; o0 = OUTS[g % CVP]
                c_ += [(f'v_cvt_pk_bf16_f32 v{o0}, v{i0}, v{i0 + 1}', None), (f'v_cvt_pk_bf16_f32 v{o0 + 1}, v{i0 + 2}, v{i0 + 3}', None)]
                if g % CVP == CVP - 1 or g == len(gs) - 1:
                    for g2 in range(g - g % CVP, g + 1):
                        _, i_, jb_ = gs[g2]; o_ = OUTS[g2 % CVP]
                        c_.append((f'ds_write_b64 v{248 + i_}, v[{o_}:{o_ + 1}] offset:{2048 * jb_}', 'lg'))
        a0 = 16 * (8 * hf + NBR * rnd); tag = f'R{hf}_{rnd}'
        r_ = [(f'ds_read_b128 {accreg(a0 + 4 * s_)}, v252 offset:{1024 * s_}', 'lg:' + tag) for s_ in range(2 * NBR)]
        t_ = [] if (DGNOST or DGNOH[hf]) else [('', 'lgw:' + tag)]
        for s_ in range(2 * NBR):
            if DGNOST or DGNOH[hf]: break
            t_ += [(f's_mov_b32 s65, {(128 * hf + 16 * NBR * rnd + 8 * s_) * 2 * M}', None),
                   (f'buffer_store_dwordx4 {accreg(a0 + 4 * s_)}, v253, s[{srd}:{srd + 3}], s65 offen offset:0{HPOL[hf]}', 'vm')]
        conv.append(c_); rd.append(r_); st.append(t_)
    out = []
    for rnd in range(len(conv)):
        out += conv[rnd]
        if rnd:
            out += st[rnd - 1]
        out += rd[rnd]
    return out + st[-1]


def store_half(hf, k, srd=24, small=False, burst=False):
    if RL and not small:
        return store_half_rl(hf, k, srd)
    TQ, KQ = (TQ0, KQ0) if ((hf == 0 and TAILH) or small) and not burst else (VW + 32 * ((k * KT + KT - (1 if (PRE or EPOV) else 2)) % NW), KQ1)
    """BF16 whole-line store of token half hf: list of (instruction, kind), kind 'vm' (store) / 'lg' (LDS op)."""
    KQ = min(KQ, 2 * NBR)   # bigload: QRB 4096 has 4 staging reads per round
    treg = (lambda x: wreg(x, 4)) if TQ != TQ0 else (lambda x: f'v[{x}:{x + 3}]')   # bigload AW: the half-1 buffer is a weight buffer (AGPRs)
    out = []
    for rnd in range(8 // NBR):
        if EPI2:
            out.append(('s_barrier', None))          # the partner wave finished reading the staging area
        if CVP:   # bigload pipelined-output-conversion: read group k, convert group k-1, write group k-2 (two register sets, no s_nop)
            gs = [(16 * (8 * hf + NBR * rnd + jb) + 4 * i, i, jb) for jb in range(NBR) for i in range(4)]
            SETS = [(TA, TA + 4), (240, 244)]
            if CVP > 1:   # batches of CVP groups: reads/converts of the batch, then its CVP ds_writes back to back (one VALU->DS switch per batch)
                OUTS = [10, 244, 246, 12, 254][:CVP]; INS = [TA, 240]
                vacc = AW and hf == 1
                for k in range(len(gs) + 1):
                    if k < len(gs) and not vacc:
                        out += [(f'v_accvgpr_read_b32 v{INS[k % 2] + r}, a{gs[k][0] + r}', None) for r in range(4)]
                    if 0 <= k - 1 < len(gs):
                        g = k - 1; i0 = INS[g % 2] if not vacc else VW + gs[g][0] - 128; o0 = OUTS[g % CVP]
                        out += [(f'v_cvt_pk_bf16_f32 v{o0}, v{i0}, v{i0 + 1}', None), (f'v_cvt_pk_bf16_f32 v{o0 + 1}, v{i0 + 2}, v{i0 + 3}', None)]
                        if g % CVP == CVP - 1 or g == len(gs) - 1:
                            for g2 in range(g - g % CVP, g + 1):
                                _, i_, jb_ = gs[g2]; o_ = OUTS[g2 % CVP]
                                out.append((f'ds_write_b64 v{248 + i_}, v[{o_}:{o_ + 1}] offset:{2048 * jb_}', 'lg'))
                gs = []
            for k in range(len(gs) + 2 if gs else 0):
                if k < len(gs):
                    out += [(f'v_accvgpr_read_b32 v{SETS[k % 2][0] + r}, a{gs[k][0] + r}', None) for r in range(4)]
                if 0 <= k - 1 < len(gs):
                    i0, o0 = SETS[(k - 1) % 2]
                    out += [(f'v_cvt_pk_bf16_f32 v{o0}, v{i0}, v{i0 + 1}', None), (f'v_cvt_pk_bf16_f32 v{o0 + 1}, v{i0 + 2}, v{i0 + 3}', None)]
                if 0 <= k - 2 < len(gs):
                    _, i_, jb_ = gs[k - 2]; o0 = SETS[(k - 2) % 2][1]
                    out.append((f'ds_write_b64 v{248 + i_}, v[{o0}:{o0 + 1}] offset:{2048 * jb_}', 'lg'))
        for jb in range(0 if CVP else NBR):
            j = 8 * hf + NBR * rnd + jb
            for i in range(4):
                a = 16 * j + 4 * i
                out += [(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}', None) for r in range(4)]
                out += [('s_nop 1', None), (f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}', None),
                        (f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}', None),
                        (f'ds_write_b64 v{248 + i}, v[{TA + 4}:{TA + 5}] offset:{(4096 if EPI2 else 2048) * jb}', 'lg')]
        if not LGP:
            out.append(('s_waitcnt lgkmcnt(0)', None))   # (bigload LGP: none; LDS executes a wave's DS ops in order, the staging area is wave-private)
        if EPI2:
            out.append(('s_barrier', None))          # both waves' rows of every token are in the staging area
        for s_ in range(2 * NBR):
            k_ = s_ % KQ
            out.append((f'ds_read_b128 {treg(TQ + 4 * k_)}, v{254 if EPI2 and s_ % 2 else 252} offset:{1024 * s_}', 'lg'))
            if k_ == KQ - 1 and not DGNOST and not DGNOH[hf]:
                out.append(('s_waitcnt lgkmcnt(0)', None) if not LGP else ('', 'lgw'))   # bigload LGP: wait only for this staging read, not the token reads issued after it
                for k2 in range(KQ):
                    ss = s_ - KQ + 1 + k2
                    out += [(f's_mov_b32 s65, {(128 * hf + 16 * NBR * rnd + (4 if EPI2 else 8) * ss) * 2 * M}', None),
                            (f'buffer_store_dwordx4 {treg(TQ + 4 * k2)}, v253, s[{srd}:{srd + 3}], s65 offen offset:0{HPOL[hf]}', 'vm')]
    return out


CVP = int(opt.get('CVP', '0'))
SLP = int(opt.get('SLP', 0))   # bigload: software-pipelined accumulator conversion in the output epilogue
assert not (CVP and EPI2) and (not AW or CVP > 1)
LGP = opt.get('LGP', '0') == '1'   # bigload: precise lgkmcnt in the output epilogue
assert not (LGP and (EPI2 or HEADH or EPOV))


def emit_pending(items):
    for x, kind in items:
        if kind == 'lgw':
            e(f"s_waitcnt lgkmcnt({min(15, lg.cnt(lambda o: o[0] == 'E'))})"); continue
        if kind and kind.startswith('lgw:'):
            e(f"s_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, t=kind[4:]: o == ('E', t)))})"); continue
        e(x)
        if kind == 'vm':
            vm.issue(('S',))
        elif kind == 'lg':
            lg.issue(('E',))
        elif kind and kind.startswith('lg:'):
            lg.issue(('E', kind[3:]))


def dyn_code_s(k, t):
    L = f'label_DynS{TYPES[k]}_{k % FT_DYN}_{t}'
    if t == 0:   # wave 0: owner attempt on queue x (SMEM atomic, returns the old {front, back} in s[82:83])
        for x in ['s_cmp_eq_u32 s5, 0', f's_cbranch_scc0 {L}_skip', 's_mov_b32 s82, 1', 's_mov_b32 s83, 0',
                  's_atomic_add_x2 s[82:83], s[84:85], s92 glc   // DYNS: owner attempt', f'{L}_skip:']:
            e(x)
    elif t == TB1:   # wave 0: own ticket, else steal from groups x+1, x+2, ... (blocking SMEM attempts, wave 0 only); broadcast g through LDS
        for x in ['s_cmp_eq_u32 s5, 0', f's_cbranch_scc0 {L}_bc', 's_waitcnt lgkmcnt(0)', *([f's_min_u32 s83, s83, {BMAX}   // DYNB: thief attempts beyond the half region take nothing'] if BMAX else []),
                  f's_add_u32 s82, s82, {PCL}', 's_add_u32 s91, s82, s83',
                  f's_cmp_lt_u32 s91, {NQE}', f's_cbranch_scc0 {L}_steal', 's_mov_b32 s93, s89', f's_branch {L}_dec',
                  f'{L}_steal:', *(['s_lshr_b32 s91, s2, 3', f"s_cmp_ge_u32 s91, {opt['DYNSW']}   // DYNSW: only workgroups j < DYNSW of a group steal", 's_mov_b32 s90, -1', f's_cbranch_scc1 {L}_bc'] if 'DYNSW' in opt else []),
                  's_mov_b32 s91, 1', f'{L}_try:', 's_add_u32 s93, s89, s91', 's_and_b32 s93, s93, 7', 's_lshl_b32 s68, s93, 3',
                  's_mov_b32 s82, 0', 's_mov_b32 s83, 1', 's_atomic_add_x2 s[82:83], s[84:85], s68 glc   // DYNS: steal attempt', 's_waitcnt lgkmcnt(0)',
                  *([f's_cmp_lt_u32 s83, {BMAX}', f's_cbranch_scc0 {L}_fail'] if BMAX else []),
                  f's_add_u32 s82, s82, {PCL}', 's_add_u32 s82, s82, s83', f's_cmp_lt_u32 s82, {NQE}', f's_cbranch_scc1 {L}_got',
                  f'{L}_fail:', 's_add_u32 s91, s91, 1', 's_cmp_lt_u32 s91, 8', f's_cbranch_scc1 {L}_try', 's_mov_b32 s90, -1', f's_branch {L}_bc',
                  f'{L}_got:', 's_add_u32 s69, s69, 1   // DYNS: steals (TS record)', f's_sub_u32 s82, {NQE - 1}, s83   // stolen entry',
                  f'{L}_dec:'] + (['s_mov_b32 s91, 0', f's_cmp_lt_u32 s82, {NQ - DYNH}', f's_cbranch_scc1 {L}_full', f's_sub_u32 s82, s82, {NQ - DYNH}', 's_and_b32 s91, s82, 1',
                                   's_lshr_b32 s82, s82, 1', f's_add_u32 s82, s82, {NQ - DYNH}', 's_lshl_b32 s91, s91, 29', 's_or_b32 s91, s91, 0x40000000', f'{L}_full:']
                                  if DYNH else []) + \
                 [f's_mul_i32 s90, s93, {NQ}', 's_add_u32 s90, s90, s82   // g = queue y entry']  + (['s_or_b32 s90, s90, s91   // | type, h'] if DYNH else []) + [
                  f'{L}_bc:', 'v_mov_b32 v5, s90', 's_lshl_b32 s64, s5, 2', f's_add_u32 s64, s64, {TK}', 'v_mov_b32 v13, s64',
                  's_mov_b64 exec, 1', 'ds_write_b32 v13, v5', 's_mov_b64 exec, -1']:
            e(x)
        lg.issue(('KW', k))
        e(f"s_waitcnt lgkmcnt({min(15, lg.cnt(lambda o: o == ('KW', k)))})"); e('s_barrier'); e(f'v_mov_b32 v13, {TK}'); e('ds_read_b32 v5, v13   // DYNS: wave 0 ticket')
        lg.issue(('KR', k))
    elif t == TB2:   # next tile's bases
        e(f"s_waitcnt lgkmcnt({min(15, lg.cnt(lambda o: o == ('KR', k)))})"); e('v_readfirstlane_b32 s90, v5')
        for x in tile_bases(61):
            e(x)


def dyn_code_p(k, t):
    L = f'label_DynP_{k % FT_DYN}_{t}'
    att = lambda: ['s_add_u32 s93, s89, s88', 's_and_b32 s93, s93, 7', 's_lshl_b32 s68, s93, 3', 's_mov_b32 s82, 0', 's_mov_b32 s83, 1',
                   's_atomic_add_x2 s[82:83], s[84:85], s68 glc   // DYNP: steal attempt on group x + s88']
    dec = lambda: [f's_mul_i32 s90, s93, {NQ}', 's_add_u32 s90, s90, s82   // g = queue y entry', 's_mov_b32 s88, 0']
    if t == 0:
        dyn_code_s(k, t); return
    if t == TB1:   # own ticket or the first steal attempt (group x+1)
        x = ['s_cmp_eq_u32 s5, 0', f's_cbranch_scc0 {L}_end', 's_waitcnt lgkmcnt(0)', f's_add_u32 s82, s82, {PCL}', 's_add_u32 s91, s82, s83',
             f's_cmp_lt_u32 s91, {NQ}', f's_cbranch_scc0 {L}_steal', 's_mov_b32 s93, s89'] + dec() + [f's_branch {L}_end', f'{L}_steal:', 's_mov_b32 s88, 1', 's_mov_b32 s90, -1'] + att() + [f'{L}_end:']
    elif t < TB2:   # previous attempt's result; next attempt (s88 = victim offset, 0 = resolved)
        x = ['s_cmp_eq_u32 s5, 0', f's_cbranch_scc0 {L}_end', 's_cmp_eq_u32 s88, 0', f's_cbranch_scc1 {L}_end', 's_waitcnt lgkmcnt(0)',
             f's_add_u32 s91, s82, {PCL}', 's_add_u32 s91, s91, s83', f's_cmp_lt_u32 s91, {NQ}', f's_cbranch_scc0 {L}_next',
             's_add_u32 s69, s69, 1   // steals', f's_sub_u32 s82, {NQ - 1}, s83'] + dec() + [f's_branch {L}_end', f'{L}_next:', 's_add_u32 s88, s88, 1',
             's_cmp_lt_u32 s88, 8', f's_cbranch_scc1 {L}_try', 's_mov_b32 s88, 0', f's_branch {L}_end', f'{L}_try:'] + att() + [f'{L}_end:']
    elif t == TB2:   # broadcast wave 0's ticket
        for x_ in ['v_mov_b32 v5, s90', 's_lshl_b32 s64, s5, 2', f's_add_u32 s64, s64, {TK}', 'v_mov_b32 v13, s64', 's_mov_b64 exec, 1', 'ds_write_b32 v13, v5', 's_mov_b64 exec, -1']:
            e(x_)
        lg.issue(('KW', k))
        e(f"s_waitcnt lgkmcnt({min(15, lg.cnt(lambda o: o == ('KW', k)))})"); e('s_barrier'); e(f'v_mov_b32 v13, {TK}'); e('ds_read_b32 v5, v13   // DYNP: wave 0 ticket')
        lg.issue(('KR', k)); return
    else:   # TB2 + 1: next tile's bases
        e(f"s_waitcnt lgkmcnt({min(15, lg.cnt(lambda o: o == ('KR', k)))})"); e('v_readfirstlane_b32 s90, v5')
        for x_ in tile_bases(61):
            e(x_)
        return
    for x_ in x:
        e(x_)


def dyn_code(k, t):
    if DYNS and DYNP:
        return dyn_code_p(k, t)
    if DYNS:
        if t != TBB:
            dyn_code_s(k, t)
        return
    L = f'label_Dyn_{t}'   # one tile per loop body: labels are unique after folding
    if t == 0:   # owner attempt (wave 0 on queue x, others on their dummy word) and a probe of all 8 queue words (add 0, lanes 0..7)
        for x in ['v_mov_b32 v12, 1', 'v_mov_b32 v13, 0', 's_mov_b64 exec, 1',
                  'buffer_atomic_add_x2 v[12:13], off, s[84:87], s92 sc0   // DYN: owner attempt (returns {front, back})']:
            if not ('DYNNA' in opt and 'atomic' in x): e(x)
        if 'DYNNA' not in opt: vm.issue(('A', k))
        for x in ['s_mov_b64 exec, 0xff', 'v_mov_b32 v254, 0', 'v_mov_b32 v255, 0', 'v_lshlrev_b32 v5, 3, v1',
                  'buffer_atomic_add_x2 v[254:255], v5, s[84:87], 0 offen sc0   // DYN: probe queue words 0..7', 's_mov_b64 exec, -1']:
            if not ('DYNNA' in opt and 'atomic' in x): e(x)
        if 'DYNNA' not in opt: vm.issue(('Q', k))
    elif t == TB1:   # own ticket valid: g; else choose the queue with the most entries left and steal from its back
        if 'DYNNA' not in opt: e(f"s_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ('Q', k)))})")
        for x in ['v_readfirstlane_b32 s91, v12', 'v_readfirstlane_b32 s88, v13', f's_add_u32 s91, s91, {PCL}', 's_add_u32 s88, s88, s91',
                  f's_cmp_lt_u32 s88, {NQ}', f's_cbranch_scc0 {L}_need', f's_mul_i32 s90, s89, {NQ}', 's_add_u32 s90, s90, s91   // own ticket',
                  's_mov_b32 s88, 0', 's_mov_b32 s91, s93', 'v_mov_b32 v13, 0', f's_branch {L}_go', f'{L}_need:',
                  's_mov_b32 s88, 0', 's_mov_b32 s90, -1']:
            e(x)
        for i_ in ([] if 'DYNNS' in opt else range(8)):   # DYNNS (diagnostic): no stealing
            for x in [f'v_readlane_b32 s64, v254, {i_}', f'v_readlane_b32 s65, v255, {i_}', 's_add_u32 s64, s64, s65',
                      f's_sub_i32 s64, {NQ - PCL}, s64', 's_cmp_gt_i32 s64, s88', 's_cselect_b32 s88, s64, s88', f's_cselect_b32 s90, {i_}, s90']:
                e(x)
        for x in ['s_cmp_eq_u32 s90, -1', 's_cselect_b32 s88, 0, 1', 's_lshl_b32 s91, s90, 3', 's_cmp_eq_u32 s88, 0', 's_cselect_b32 s91, s93, s91',
                  'v_mov_b32 v13, s88', 's_add_u32 s88, s90, 1', 's_cmp_eq_u32 s90, -1', 's_cselect_b32 s88, 0, s88   // victim + 1 (0: none)',
                  's_mov_b32 s90, -1', f'{L}_go:', 's_cmp_eq_u32 s5, 0', 's_cselect_b32 s91, s91, s93   // waves 1..3: dummy word',
                  'v_mov_b32 v12, 0', 's_mov_b64 exec, 1', 'buffer_atomic_add_x2 v[12:13], off, s[84:87], s91 sc0   // DYN: steal attempt (add {0,1}) or no-op (add 0)',
                  's_mov_b64 exec, -1']:
            if not ('DYNNA' in opt and 'atomic' in x): e(x)
        if 'DYNNA' not in opt: vm.issue(('S', k))
    elif t == TB2:   # steal result -> g (or -1: no tile); broadcast wave 0's g through LDS
        if 'DYNNA' not in opt: e(f"s_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ('S', k)))})")
        for x in ['s_cmp_eq_u32 s88, 0', f's_cbranch_scc1 {L}_fin', 'v_readfirstlane_b32 s64, v12', 'v_readfirstlane_b32 s65, v13',
                  f's_add_u32 s64, s64, {PCL}', 's_add_u32 s64, s64, s65', f's_cmp_lt_u32 s64, {NQ}', f's_cbranch_scc0 {L}_fin',
                  's_sub_u32 s88, s88, 1', f's_mul_i32 s90, s88, {NQ}', f's_add_u32 s90, s90, {NQ - 1}', 's_sub_u32 s90, s90, s65   // stolen ticket',
                  f'{L}_fin:', 'v_mov_b32 v5, s90', 's_lshl_b32 s64, s5, 2', f's_add_u32 s64, s64, {TK}', 'v_mov_b32 v13, s64',
                  's_mov_b64 exec, 1', 'ds_write_b32 v13, v5', 's_mov_b64 exec, -1']:
            e(x)
        lg.issue(('KW', k))
        e(f"s_waitcnt lgkmcnt({min(15, lg.cnt(lambda o: o == ('KW', k)))})"); e('s_barrier'); e(f'v_mov_b32 v13, {TK}'); e('ds_read_b32 v5, v13   // DYN: wave 0 ticket')
        lg.issue(('KR', k))
    else:   # TBB: next tile's bases
        e(f"s_waitcnt lgkmcnt({min(15, lg.cnt(lambda o: o == ('KR', k)))})"); e('v_readfirstlane_b32 s90, v5')
        if 'DYNDG' in opt:   # diagnostic (correct output): queue traffic as DYN, but the static tile order (g = x NQ + k PCL + wg / 8)
            assert NQ % PCL == 0
            for x in [f's_mul_i32 s90, s89, {NQ}', f's_mul_i32 s64, s61, {PCL}', 's_add_u32 s90, s90, s64', 's_lshr_b32 s64, s2, 3', 's_add_u32 s90, s90, s64',
                      f's_cmp_lt_u32 s61, {NQ // PCL}', 's_cselect_b32 s90, s90, -1']:
                e(x)
        for x in tile_bases(61):
            e(x)


# ------------------------------------------------------------------ tiles (unrolled, then folded into a loop)
plans = {}
for u0 in range(NTL * KT + (1 if PRE else 0)):
    for blk, f in plan(u0):
        uu = u0 + blk // 16
        if BSP < 8 and blk >= 16:
            assert uu // KT == u0 // KT, 'spread token copy crosses a tile boundary'
        jb_ = blk % 16 if TYPES[uu // KT] == 0 else (blk % 16) // 2   # half piece: two plan blocks per MFMA block
        plans.setdefault(POS[(uu // KT, uu % KT, jb_)], []).append(f)
if PRE:   # tile 0: its step-0 loads in the prologue, as every later tile gets them before the previous tile's half-1 store
    for blk in range(16):
        for f in plans.get(POS[(0, 0, blk)], []):
            f()
        plans[POS[(0, 0, blk)]] = []
tstart = []; pending = []; EPK = 1
for p in range(NP_REAL):
    k, t, j = SEQ[p]; u = step(SEQ[p])
    if t == 0 and j == 0:
        tstart.append(len(code))
        e(f'/* tile {k} */')
        if DYN and k % FT_DYN:   # xcdbal: loop body of FT_DYN tiles; leave inside the body when this tile does not exist
            e('s_cmp_eq_u32 s73, 0                        // DYN: no such tile'); e('s_cbranch_scc1 label_DynExit')
        e('s_mov_b64 s[24:25], s[80:81]                 // D of this tile')
        e('s_add_u32 s61, s61, 1')
        for x in ([] if DYN else tile_bases(61)):
            e(x)
        if HEADH:   # previous tile's half-1 store (tile 0: SRD s[84:87] has num_records 0, the stores are dropped)
            assert not pending
            pending = [('s_nop 7', None)] + store_half(1, k - 1, srd=84, small=True)
            EPK = -(-len(pending) // (4 * 8 * HEADH - 4))
        if EPOV:   # previous tile's half-1 store under this tile's blocks 0..7 of K step 0 (they use a[0:127] only)
            assert not pending
            pending = [('s_nop 7', None)] + store_half(1, k - 1, srd=84)
            EPK = -(-len(pending) // (4 * 8 - 2))
    if (HEADH or EPOV) and (t, j) == (0, 8):
        assert not pending, 'previous half-1 store did not fit in the head'
    if p == FIRST[u]:
        e(f'/* K step {u} (tile {k} K tile {t}) */')
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: (o[0] == "W" and o[1] == u) or (o[0] == "C" and o[1] == (u // 2 if not DGNOSC else (u // 2) // (KT // 2) * (KT // 2)))))})')
    if p + R < len(SEQ):
        u2 = step(SEQ[p + R])
        if FIRST[u2] == p + R:      # first read of step u2: B(u2) in every wave's LDS
            c_ = vm.cnt(lambda o, u2=u2: o[0] == "B" and o[1] == BL[u2])
            if SBL and u2 % 2 == 0:
                c_ = min(c_, vm.cnt(lambda o, q=u2 // 2: o == ('SB', q)))
            e(f's_waitcnt vmcnt({min(63, c_)})'); e('s_barrier')
            if SBL and u2 % 2 == 0:
                sb_reads(u2 // 2)
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p: o[0] == "T" and o[1] == p))})')
    if SLP and j == 8:   # bigload diagnostic (correct output): every wave sleeps SLP x 64 cycles once per K step
        e(f's_sleep {SLP}')
    if DYN and j == 0 and t in DSTEPS:
        dyn_code(k, t)
    mine = plans.get(p, [])
    per = -(-len(mine) // 3)
    for i in range(4):
        mfma(p, i)
        if i == 0 and p + R < len(SEQ):
            reads(p + R)
        if i >= 1:
            for f in mine[per * (i - 1):per * i]:
                f()
        if pending:
            emit_pending(pending[:EPK]); del pending[:EPK]
    if TYPES[k] == 1 and (t, j) == (KT - 1, 7):   # half piece: its store after its last MFMA (weight buffer of K step KT-2 for the staging reads)
        emit_pending([('s_nop 7', None)] + store_half(0, k, burst=True))
    elif TAILH and (t, j) == (KT - 1, 7):           # last half-0 MFMA block: half-0 store over the rest of the tile
        pending = [('s_nop 7', None)] + store_half(0, k)
        EPK = -(-len(pending) // (4 * 8 * TAILH - 4))
    if (t, j) == (KT - 1, 15):                    # last MFMA block of the tile
        assert not pending, 'half-0 store did not fit'
        if HEADH or EPOV:
            emit_pending([('s_nop 7', None)] + ([] if TAILH else store_half(0, k)))
            e('s_mov_b64 s[84:85], s[24:25]               // D of this tile for the half-1 store under the next head'); e('s_mov_b32 s86, -1')
        else:
            if PRE:   # next tile's step-0 loads ahead of the half-1 stores in the VMEM queue (barrier: every wave done with this stage)
                e('s_barrier                                   // PRE: all waves finished reading the last K tile stage')
                for blk in range(16):
                    for f in plans.get(POS[(k + 1, 0, blk)], []):
                        f()
                    plans[POS[(k + 1, 0, blk)]] = []
            emit_pending([('s_nop 7', None)] + ([] if TAILH else store_half(0, k)) + store_half(1, k))
tstart.append(len(code))

# ------------------------------------------------------------------ fold the tiles into a loop
norm = lambda x: re.sub(r'(vmcnt|lgkmcnt)\(\d+\)', r'\1(N)', re.sub(r'/\*.*\*/', '', x).split('//')[0]).strip()
import math
_per = math.lcm(NW, S, 4, NS // math.gcd(NS, 16))       # period (K steps) of buffer / stage / scale / ring indices
FT = int(opt.get('FT', next(f for f in range(1, NTL + 1) if NTL % f == 0 and (((f * KT) % _per == 0 and (f % 2 == 0 or not SNAKE)) or f == NTL))))   # tiles per loop body (snake: even)
assert NTL % FT == 0
assert not DYNH or FT == 1, 'DYNH needs one tile per loop body'
body = lambda k: code[tstart[FT * k]:tstart[FT * k + FT]]
for k in (range(1, NTL // FT) if not DYNH else []):
    a_, b_ = body(0), body(k)
    if not (len(a_) == len(b_) and all(norm(x) == norm(y) for x, y in zip(a_, b_))):
        dd = [(i_, x, y) for i_, (x, y) in enumerate(zip(a_, b_)) if norm(x) != norm(y)][:6]; print(len(a_), len(b_), dd)
        raise AssertionError(f'loop body {k} differs')
loop = list(body(0))
for k in (range(1, NTL // FT) if not DYNH else []):
    for n_, (x, y) in enumerate(zip(body(k), loop)):
        mx = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', x); my = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', y)
        if mx and mx != my:
            z = y
            for (kx, vx), (ky, vy) in zip(mx, my):
                z = z.replace(f'{ky}({vy})', f'{ky}({min(int(vx), int(vy))})')
            loop[n_] = z
if DYNH:   # two loop bodies (full tiles, half pieces), each folded over its generated copies (waits: minimum over all predecessors)
    loops = {}
    for ty in (0, 1):
        ks = [k for k in range(NTL) if TYPES[k] == ty]; bd = lambda k: code[tstart[k]:tstart[k + 1]]; lp = list(bd(ks[0]))
        for k in ks[1:]:
            b_ = bd(k)
            if not (len(lp) == len(b_) and all(norm(x) == norm(y) for x, y in zip(lp, b_))):
                dd = [(i_, x, y) for i_, (x, y) in enumerate(zip(lp, b_)) if norm(x) != norm(y)][:6]; print(ty, k, len(lp), len(b_), dd)
                raise AssertionError(f'type {ty} body {k} differs')
            for n_, (x, y) in enumerate(zip(b_, lp)):
                mx = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', x); my = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', y)
                if mx and mx != my:
                    z = y
                    for (kx, vx), (ky, vy) in zip(mx, my):
                        z = z.replace(f'{ky}({vy})', f'{ky}({min(int(vx), int(vy))})')
                    lp[n_] = z
        loops[ty] = lp
    del code[tstart[0]:]
    nxt = lambda tgt: ['s_cmp_eq_u32 s73, 0                                // DYNH: no next piece', 's_cbranch_scc1 label_P16_End', 's_cmp_eq_u32 s88, 0', f's_cbranch_scc1 {tgt}']
    e('label_P16_Tile:'); code.extend(loops[0])
    for x in nxt('label_P16_Tile') + ['s_branch label_P16_Half', 'label_P16_T2:', 's_branch label_P16_Tile   // trampoline (simm16 range)']: e(x)
    e('label_P16_Half:'); code.extend(loops[1])
    for x in nxt('label_P16_T2') + ['s_branch label_P16_Half', 'label_P16_End:']: e(x)
    loop = loops[0] + loops[1]
else:
    del code[tstart[0]:]
if 'ALIGN' in opt:
    e('.p2align 6')
if not DYNH:
    e('label_P16_Tile:')
    code.extend(loop)
if 'DGXSKIP' in opt:   # bigload diagnostic (wrong output): workgroups on XCD DGXSKIP stop after the first loop trip (FT tiles)
    e('s_and_b32 s64, s2, 7'); e(f"s_cmp_eq_u32 s64, {opt['DGXSKIP']}"); e('s_cbranch_scc1 label_DgEnd')
if DYNH:
    pass
elif DYN:
    e('s_cmp_lg_u32 s73, 0                                // DYN: next tile exists'); e('s_cbranch_scc1 label_P16_Tile')
    e('label_DynExit:')
else:
    e(f's_cmp_lt_u32 s61, {"s88" if XMAP else NTL}'); e('s_cbranch_scc1 label_P16_Tile')
if 'DGXSKIP' in opt:
    e('label_DgEnd:')
if HEADH or EPOV:   # last tile's half-1 store
    for x, kind in [('s_nop 7', None)] + store_half(1, NTL - 1, srd=84, small=not EPOV):
        e(x)   # s61 counts tiles (FT per trip)
if DYNS:
    for x in ['s_cmp_eq_u32 s5, 0', 's_cbranch_scc0 label_DynEnd', 's_mov_b32 s82, 1', 's_atomic_add s82, s[84:85], 0x40 glc', 's_waitcnt lgkmcnt(0)',
              f's_cmp_eq_u32 s82, {GRID - 1}', 's_cbranch_scc0 label_DynEnd', 's_mov_b32 s82, 0', 's_mov_b32 s83, 0'] + \
             [f's_atomic_swap_x2 s[82:83], s[84:85], {hex(8 * y)}' for y in range(8)] + ['s_atomic_swap s82, s[84:85], 0x40', 's_waitcnt lgkmcnt(0)', 'label_DynEnd:']:
        e(x)
elif DYN:   # wave 0: done counter; the last workgroup resets the 8 queue words and the counter (all their attempts have returned)
    for x in ['s_cmp_eq_u32 s5, 0', 's_cbranch_scc0 label_DynEnd', 'v_mov_b32 v12, 1', 's_mov_b64 exec, 1',
              'buffer_atomic_add v12, off, s[84:87], 0 offset:64 sc0', 's_waitcnt vmcnt(0)', 's_mov_b64 exec, -1', 'v_readfirstlane_b32 s64, v12',
              f's_cmp_eq_u32 s64, {GRID - 1}', 's_cbranch_scc0 label_DynEnd', 'v_mov_b32 v12, 0', 'v_mov_b32 v13, 0', 's_mov_b64 exec, 1'] + \
             [f'buffer_atomic_swap_x2 v[12:13], off, s[84:87], 0 offset:{8 * y}' for y in range(8)] + \
             ['buffer_atomic_swap v12, off, s[84:87], 0 offset:64', 's_waitcnt vmcnt(0)', 's_mov_b64 exec, -1', 'label_DynEnd:']:
        e(x)
if TS:   # record at token row 0, bytes 128w.. of this wave's last tile (only this wave writes there; after its own stores)
    for x in ['s_waitcnt vmcnt(0)', 's_memrealtime s[62:63]', 's_memtime s[64:65]', 's_getreg_b32 s66, hwreg(HW_REG_XCC_ID)',
              's_getreg_b32 s67, hwreg(HW_REG_HW_ID)', 's_waitcnt lgkmcnt(0)',
              'v_mov_b32 v6, s98', 'v_mov_b32 v7, s99', 'v_mov_b32 v8, s62', 'v_mov_b32 v9, s63',
              'v_mov_b32 v10, s100', 'v_mov_b32 v11, s101', 'v_mov_b32 v12, s64', 'v_mov_b32 v13, s65',
              'v_mov_b32 v14, 0x58434442', 'v_mov_b32 v15, s2', 'v_mov_b32 v16, s66', 'v_mov_b32 v17, s67',
              's_mov_b64 exec, 1', 's_mov_b32 s27, 0x20000', 's_mov_b32 s26, -1',
              'buffer_store_dwordx4 v[6:9], off, s[24:27], 0 offset:0', 'buffer_store_dwordx4 v[10:13], off, s[24:27], 0 offset:16',
              'buffer_store_dwordx4 v[14:17], off, s[24:27], 0 offset:32', 'v_mov_b32 v18, s61', 'v_mov_b32 v19, s69', 'v_mov_b32 v20, s89', 'v_mov_b32 v21, 0',
              'buffer_store_dwordx4 v[18:21], off, s[24:27], 0 offset:48', 's_waitcnt vmcnt(0)']:
        e(x)
e('s_endpgm')

# ------------------------------------------------------------------ splice
T = open(src).read()
head = T[:T.index('.end_amdgpu_metadata')] + '.end_amdgpu_metadata\n'
name = re.search(r'\.amdhsa_kernel (\S+)', T).group(1)
head = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', head)
head = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {LDS}', head)
head = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 512', head)
if TS:
    head = re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 102', head)
head = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 256', head)
head = re.sub(r'\.amdhsa_user_sgpr_count \d+', '.amdhsa_user_sgpr_count 2', head)
head = re.sub(r'\.amdhsa_user_sgpr_kernarg_preload_length \d+', '.amdhsa_user_sgpr_kernarg_preload_length 0', head)
out = head + f'{name}:\n' + '\n'.join(code) + '\n'
open(dst, 'w').write(out)
print(dst, dict(S=S, D=D, R=R, NS=NS, NW=NW, GRID=GRID, NTL=NTL, FT=FT, GM=GM, TAILH=TAILH, HEADH=HEADH, QRB=QRB),
      'instructions', sum(1 for c in code if not c.startswith('/*')), 'loop body', len(loop))
