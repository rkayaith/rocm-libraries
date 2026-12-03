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
GRID = int(opt.get('GRID', 256)); NTL = MT_N * NT_N // GRID; assert NTL * GRID == MT_N * NT_N and GRID % 8 == 0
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
LDS = QB + 4 * QRB
assert LDS <= 163840, LDS


def tile_seq(k):
    q = [(k, t, j) for hf in range(2) for t in range(HEADH) for j in range(8 * hf, 8 * hf + 8)]
    q += [(k, t, j) for t in range(HEADH, KT - TAILH) for j in range(16)]
    q += [(k, t, j) for hf in range(2) for t in range(KT - TAILH, KT) for j in range(8 * hf, 8 * hf + 8)]
    return q


SEQ = sum((tile_seq(k) for k in range(NTL + 1)), [])   # + a phantom tile NTL for the reads ahead
POS = {b: p for p, b in enumerate(SEQ)}
NP_REAL = NTL * KT * 16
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
        e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v2, s[8:11], s{SW_OFF + i} offen offset:{2048 * (kt(u) % 2) + 1024 * h}{WPOL}   // W({u}) K tile {kt(u)} i{i} h{h}')
        vm.issue(('W', u))
    if i == 3 and h == 1 and u % 2 == 1:
        if rev(u):
            e('s_sub_u32 s8, s8, 4096'); e('s_subb_u32 s9, s9, 0')
        else:
            e('s_add_u32 s8, s8, 4096'); e('s_addc_u32 s9, s9, 0')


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
        e('s_mov_b64 s[12:13], s[74:75]             // tokens: next tile'); e('s_mov_b32 s14, s73')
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
            e('s_mov_b64 s[20:21], s[78:79]'); e('s_mov_b32 s22, s73')
    b = VS + 10 * (p % 2) + k
    if k < 2:
        e(f'buffer_load_dword v{b}, v14, s[16:19], s{SG_OFF + k} offen offset:0   // SA pair {p} g{k}')
    else:
        e(f'buffer_load_dword v{b}, v14, s[20:23], s{SG_OFF + k - 2} offen offset:0   // SB pair {p} g{k - 2}')
    vm.issue(('C', p))
    if k == 9:
        if rev(2 * p):
            e('s_sub_u32 s16, s16, 256'); e('s_subb_u32 s17, s17, 0')
            e('s_sub_u32 s20, s20, 256'); e('s_subb_u32 s21, s21, 0')
        else:
            e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
            e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def reads(p):
    k, t, j = SEQ[p]; st = STG[step(SEQ[p])]; sl = VT + 8 * (p % NS)
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VR + 2 * st + h} offset:{2048 * j}   // T({k},{t},{j}) h{h}')
        lg.issue(('T', p))


def mfma(p, i):
    k, t, j = SEQ[p]; u = step(SEQ[p])
    a = 16 * j + 4 * i; w = VW + 32 * (u % NW) + 8 * i; sl = VT + 8 * (p % NS); sc = VS + 10 * ((u // 2) % 2)
    c = '0' if t == 0 else f'a[{a}:{a + 3}]'
    if DGNOMFMA:   # diagnostic (wrong output): no MFMAs, data movement only
        return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{w}:{w + 7}], v[{sl}:{sl + 7}], {c}, '
      f'v{sc + (i >> 1)}, v{sc + 2 + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{kt(u) & 1},{kt(u) & 1}] cbsz:0 blgp:0')


def tile_bases(cnt):
    """SRD bases of logical workgroup G = s[cnt] * GRID + wg into s70..s81; s73 = num_records (0 past the last tile)."""
    GS = GM * MT_N; MAG = -(-(1 << 32) // GS); lg2 = GM.bit_length() - 1
    out = [f's_mul_i32 s64, s{cnt}, {GRID}', 's_add_u32 s64, s64, s2                 // G',
           *([] if 'NOXCD' in opt else ['s_and_b32 s65, s64, 7', 's_lshr_b32 s64, s64, 3', f's_mul_i32 s65, s65, {MT_N * NT_N // 8}', 's_add_u32 s64, s64, s65   // g']),
           f's_mov_b32 s65, {MAG}', 's_mul_hi_u32 s66, s64, s65                 // grp',
           f's_mul_i32 s65, s66, {GS}', 's_sub_u32 s64, s64, s65                    // r',
           f's_and_b32 s65, s64, {GM - 1}', f's_lshl_b32 s66, s66, {lg2}', 's_add_u32 s63, s66, s65   // nt',
           f's_lshr_b32 s62, s64, {lg2}                // mt',
           f's_cmp_lt_u32 s{cnt}, {NTL}', 's_cselect_b32 s73, -1, 0         // num_records (0: no such tile)']
    if MAP == 'rb':   # bigstore row-band map: XCD x owns weight tiles WPX*x.., tile period k covers token tiles TPP*k..; all XCDs write the same token rows at once
        WPX = MT_N // 8; TPP = 32 // WPX; lw = WPX.bit_length() - 1; lt = TPP.bit_length() - 1
        assert WPX * 8 == MT_N and WPX * TPP == 32 and NTL * TPP == NT_N
        out = [f's_and_b32 s65, s2, 7', f's_lshr_b32 s66, s2, 3', f's_lshr_b32 s62, s66, {lt}', f's_lshl_b32 s65, s65, {lw}',
               's_add_u32 s62, s62, s65                    // mt = WPX x + i / TPP', f's_and_b32 s63, s66, {TPP - 1}',
               f's_lshl_b32 s64, s{cnt}, {lt}', 's_add_u32 s63, s63, s64                    // nt = TPP k + i % TPP',
               f's_cmp_lt_u32 s{cnt}, {NTL}', 's_cselect_b32 s73, -1, 0         // num_records (0: no such tile)']
    def add64(dst, lo, terms):
        r = []
        for k_, x in enumerate(terms):
            r.append(x if k_ == 0 else x.replace('s64', 's65', 1))
            if k_:
                r.append('s_add_u32 s64, s64, s65')
        return r + [f's_add_u32 s{dst}, s{lo}, s64', f's_addc_u32 s{dst + 1}, s{lo + 1}, 0']
    out += add64(70, 28, [f's_mul_i32 s64, s62, {16 * 16 * K}', f's_mul_i32 s64, s5, {4 * 16 * K}'])
    out += add64(74, 32, [f's_mul_i32 s64, s63, {256 * K}'])
    out += add64(76, 30, [f's_mul_i32 s64, s62, {8 * K}', f's_mul_i32 s64, s5, {2 * K}'])
    out += add64(78, 34, [f's_mul_i32 s64, s63, {8 * K}'])
    if EPI2:   # wave pair p = w >> 1 stores rows 128p..128p+127; the odd wave stores tokens 32..63 of each 64-token round
        out += ['s_lshr_b32 s67, s5, 1', 's_and_b32 s68, s5, 1']
        out += add64(80, 36, ['s_lshl_b32 s64, s62, 9', 's_lshl_b32 s64, s67, 8', f's_mul_i32 s64, s63, {256 * M * 2}', f's_mul_i32 s64, s68, {32 * M * 2}'])
    else:
        out += add64(80, 36, ['s_lshl_b32 s64, s62, 9', 's_lshl_b32 s64, s5, 7', f's_mul_i32 s64, s63, {256 * M * 2}'])
    return out


# ------------------------------------------------------------------ prologue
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
e('s_mov_b32 s61, 0                                  // tile counter k')
for x in tile_bases(61):
    e(x)
for b in (8, 12, 16, 20, 24):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
if SNAKE:
    e('s_mov_b64 s[82:83], s[74:75]                   // token tile base of this workgroup (the same for all its tiles; the phantom tile may differ)')
if HEADH or EPOV:
    e('s_mov_b32 s87, 0x20000'); e('s_mov_b32 s86, 0                                  // tile -1: no stores')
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
    u = u0 + S - 1
    if SNAKE and (u < S or u not in LOADS):
        return ops
    for q in range(8):
        ops.append((JB + (q * R) // 8, (lambda u=u, q=q: b_load(u, q))))
    return ops


PRE = int(opt.get('PRE', 0))   # bigstore: the next tile's first-step loads (weights, scales, token stage) issued before the half-1 store burst


def store_half(hf, k, srd=24, small=False):
    TQ, KQ = (TQ0, KQ0) if (hf == 0 and TAILH) or small else (VW + 32 * ((k * KT + KT - (1 if (PRE or EPOV) else 2)) % NW), KQ1)
    """BF16 whole-line store of token half hf: list of (instruction, kind), kind 'vm' (store) / 'lg' (LDS op)."""
    out = []
    for rnd in range(8 // NBR):
        if EPI2:
            out.append(('s_barrier', None))          # the partner wave finished reading the staging area
        for jb in range(NBR):
            j = 8 * hf + NBR * rnd + jb
            for i in range(4):
                a = 16 * j + 4 * i
                out += [(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}', None) for r in range(4)]
                out += [('s_nop 1', None), (f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}', None),
                        (f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}', None),
                        (f'ds_write_b64 v{248 + i}, v[{TA + 4}:{TA + 5}] offset:{(4096 if EPI2 else 2048) * jb}', 'lg')]
        out.append(('s_waitcnt lgkmcnt(0)', None))
        if EPI2:
            out.append(('s_barrier', None))          # both waves' rows of every token are in the staging area
        for s_ in range(2 * NBR):
            k_ = s_ % KQ
            out.append((f'ds_read_b128 v[{TQ + 4 * k_}:{TQ + 4 * k_ + 3}], v{254 if EPI2 and s_ % 2 else 252} offset:{1024 * s_}', 'lg'))
            if k_ == KQ - 1 and not DGNOST and not DGNOH[hf]:
                out.append(('s_waitcnt lgkmcnt(0)', None))
                for k2 in range(KQ):
                    ss = s_ - KQ + 1 + k2
                    out += [(f's_mov_b32 s65, {(128 * hf + 16 * NBR * rnd + (4 if EPI2 else 8) * ss) * 2 * M}', None),
                            (f'buffer_store_dwordx4 v[{TQ + 4 * k2}:{TQ + 4 * k2 + 3}], v253, s[{srd}:{srd + 3}], s65 offen offset:0{HPOL[hf]}', 'vm')]
    return out


def emit_pending(items):
    for x, kind in items:
        e(x)
        if kind == 'vm':
            vm.issue(('S',))
        elif kind == 'lg':
            lg.issue(('E',))


# ------------------------------------------------------------------ tiles (unrolled, then folded into a loop)
plans = {}
for u0 in range(NTL * KT + (1 if PRE else 0)):
    for blk, f in plan(u0):
        plans.setdefault(POS[(u0 // KT, u0 % KT, blk)], []).append(f)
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
        e('s_mov_b64 s[24:25], s[80:81]                 // D of this tile')
        e('s_add_u32 s61, s61, 1')
        for x in tile_bases(61):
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
            e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u2=u2: o[0] == "B" and o[1] == BL[u2]))})'); e('s_barrier')
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p: o[0] == "T" and o[1] == p))})')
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
    if TAILH and (t, j) == (KT - 1, 7):           # last half-0 MFMA block: half-0 store over the rest of the tile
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
body = lambda k: code[tstart[FT * k]:tstart[FT * k + FT]]
for k in range(1, NTL // FT):
    a_, b_ = body(0), body(k)
    if not (len(a_) == len(b_) and all(norm(x) == norm(y) for x, y in zip(a_, b_))):
        dd = [(i_, x, y) for i_, (x, y) in enumerate(zip(a_, b_)) if norm(x) != norm(y)][:6]; print(len(a_), len(b_), dd)
        raise AssertionError(f'loop body {k} differs')
loop = list(body(0))
for k in range(1, NTL // FT):
    for n_, (x, y) in enumerate(zip(body(k), loop)):
        mx = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', x); my = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', y)
        if mx and mx != my:
            z = y
            for (kx, vx), (ky, vy) in zip(mx, my):
                z = z.replace(f'{ky}({vy})', f'{ky}({min(int(vx), int(vy))})')
            loop[n_] = z
del code[tstart[0]:]
if 'ALIGN' in opt:
    e('.p2align 6')
e('label_P16_Tile:')
code.extend(loop)
e(f's_cmp_lt_u32 s61, {NTL}'); e('s_cbranch_scc1 label_P16_Tile')
if HEADH or EPOV:   # last tile's half-1 store
    for x, kind in [('s_nop 7', None)] + store_half(1, NTL - 1, srd=84, small=not EPOV):
        e(x)   # s61 counts tiles (FT per trip)
e('s_endpgm')

# ------------------------------------------------------------------ splice
T = open(src).read()
head = T[:T.index('.end_amdgpu_metadata')] + '.end_amdgpu_metadata\n'
name = re.search(r'\.amdhsa_kernel (\S+)', T).group(1)
head = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', head)
head = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {LDS}', head)
head = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 512', head)
head = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 256', head)
head = re.sub(r'\.amdhsa_user_sgpr_count \d+', '.amdhsa_user_sgpr_count 2', head)
head = re.sub(r'\.amdhsa_user_sgpr_kernarg_preload_length \d+', '.amdhsa_user_sgpr_kernarg_preload_length 0', head)
out = head + f'{name}:\n' + '\n'.join(code) + '\n'
open(dst, 'w').write(out)
print(dst, dict(S=S, D=D, R=R, NS=NS, NW=NW, GRID=GRID, NTL=NTL, FT=FT, GM=GM, TAILH=TAILH, HEADH=HEADH, QRB=QRB),
      'instructions', sum(1 for c in code if not c.startswith('/*')), 'loop body', len(loop))
