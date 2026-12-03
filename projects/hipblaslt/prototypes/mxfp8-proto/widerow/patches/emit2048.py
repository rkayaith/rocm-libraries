#!/usr/bin/env python3
"""n2048b: re-emitted K loop for the MT128x96x256 chain B kernel (FlyDSL-structured), hand-written assembly.

usage: emit_loop.py SRC.s DST.s [S=2] [D=1] [SC=tile|pre] [ACC=agpr|vgpr] [SPREAD=...] [STAGE]
SRC: a patch_direct.py kernel (direct lean store after label_SkipToEnd). The code between '/* PRELOOP start */' and
'label_SkipToEnd:' is replaced; the generic prologue before it is kept and provides SrdA/SrdB/SrdMXSA/SrdMXSB,
the B global-read offset v7 with row strides s57/s58, and the B LDS-read offsets v8/v10 (generated values).

Problem (hipBLASLt descriptor): M=1152 weights (A, preshuffled COL16_4R16, straight to registers), N=2048 tokens
(B, LDS-DMA through an LDS ring), K=5120 = 20 K tiles of 256. Wave w owns weight rows 32w..32w+31 of the 128-row
tile and all 96 tokens: 24 MFMA 16x16x128 per K tile, acc[8j+4i+r] = C[32w+16i+4(l/16)+r][16j+l%16].

Pipeline (one barrier per K tile, FlyDSL structure):
  iteration t:  s_waitcnt vmcnt(n) lgkmcnt(0)   (B(t+1) and its scales in LDS, own weights W(t) in registers)
                s_barrier                        (tile t+1 visible; every wave finished reading tile t's stage)
                ds_read tile t+1 -> RB[(t+1)%2]  (24 x b128 + scale reads), interleaved with
                24 MFMA of tile t (RB[t%2], WB[t%NW]) and the VMEM loads of this iteration:
                B(t+S) -> LDS stage t%S (6 LDS-DMA), weights W(t+D) -> WB[(t+D)%NW] (8 dwordx4),
                per-tile scales (SC=tile) for t+S (2 LDS-DMA, as the generated kernel).
  S = activation LDS stages (loads S tiles ahead of the MFMA, S-1 ahead of the LDS reads);
  D = weight register lookahead with NW = D+1 register buffers (FlyDSL bdD).
  SC=pre: whole-K scale panels loaded once (weight scales: each wave its own 32-row group, 5 x 1 KB; token scales:
  3 x 5120 B shared, 15 x 1 KB over the 4 waves), read per tile with ds_read_b32 (FlyDSL scale_preload).
  RB[0] in VGPRs, RB[1] in AGPRs a[48:143] (FlyDSL also feeds MFMAs from AGPRs); ACC=vgpr puts the accumulators
  in VGPRs (FlyDSL) instead of a[0:47] (the epilogue then reads them directly).
Every vmcnt is computed by simulating the issue order of all 20 K tiles (loop copies asserted trip-invariant).
LDS map: B stage s at 24576*s; per-tile scale stage s at 73728 + 8192*s (A 4 KB, B 4 KB); panels A 73728 (20 KB),
B 94208 (15 KB); epilogue staging at 110592 (STAGE: patch_direct 'stage' block relocated there).
Launch-specific: K = 5120 (20 tiles), the measured 198-workgroup launch (see patch_direct.py).
"""
import re, sys, math
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
S = int(opt.get('S', 2)); D = int(opt.get('D', 1)); SC = opt.get('SC', 'tile'); ACC = opt.get('ACC', 'agpr')
NW = D + 1; NT = int(opt.get('NT', 20))   # NT < 20: diagnostic, first NT K tiles only
RSPLIT = int(opt.get('RPM', 2))         # LDS reads emitted after each MFMA
LSTART = int(opt.get('LSTART', 1))      # first MFMA after which VMEM loads are placed
LEVERY = int(opt.get('LEVERY', 1))      # one VMEM load (with its setup) after every LEVERY MFMAs
assert S >= 2 and D >= 1 and S >= D
U = math.lcm(S, NW, 2, int(opt.get("BPAIR", 1)))   # rotgap: BPAIR period
NLOOP = (NT - S) // U                   # loop trips (every load of a loop tile is in range)
T_LOOP = NLOOP * U

WB = [20, 160, 224][:NW]                # weight register buffers (32 VGPRs each)
assert NW <= 3
# ACC=agpr: acc a[0:47], RB[0] v[52:147], RB[1] a[48:143]
# ACC=vgpr: acc v[52:99], RB[0] a[48:143], RB[1] a[144:239]
RBLOC = [('v', 52), ('a', 48)] if ACC == 'agpr' else [('a', 48), ('a', 144)]
SAV = [18, 19]                          # weight-scale regs per RB parity
SBV = [[148, 149, 150], [151, 152, 153]]
ACCV = 52                               # ACC=vgpr: v[52:99]
BS = [24576 * s for s in range(S)]      # B stage bases
SCS = [73728 + 8192 * s for s in range(S)]
if 'LOWSC' in opt:   # diagnostic: per-tile scale stages below 64 KB
    SCS = [49152 + 8192 * s for s in range(S)]
if 'GENLDS' in opt:  # diagnostic: the generated kernel's LDS addresses (S = 2 only)
    assert S == 2
    BS = [0x8000, 0x18000]; SCS = [0xe000, 0x1e000]
PA = 24576 * S if S > 3 else 73728; PB = PA + 20480   # rotgap: panels above S stages
STG = max(110592, PB + 16384); LDS = STG + 28672      # epilogue staging past the panels
assert LDS <= 163840, LDS
BPAIR = int(opt.get('BPAIR', 1))   # rotgap: activation K tiles loaded in groups of BPAIR every BPAIR iterations
CS = int(opt.get('CS', 0))         # widerow AIHPBLAS-5999-compact-scales: weight scales from the compact 32x32 tensor (bind layout pc): wave w's
# 160-B row (group 4 tile + w) by one dword LDS-DMA to PA + 256 w; per K tile two ds_read_u8 (K half 0 -> v18/v19, K half 1 -> v220/v221),
# A scale byte 0 (op_sel / op_sel_hi A = 0, as midgap's gen128 CS); d16_hi packing into one dword gave wrong results (rel. L2 0.71 / 1.0)
WIDE = int(opt.get('WIDE', 0))     # widerow wide-row-activation-copies: each copy = 4 token rows x 256 B (whole K tile), row pitch 256 B,
# 16-B chunk c of row r at slot c ^ (r % 16); wave w copy (a, h) covers rows 32a + 16h + 4w .. +3 (lane l: row + l/16, slot l%16)
assert not CS or (SC == 'pre' and NLOOP <= 1)   # per-tile SA byte offsets are immediates
assert not WIDE or (S <= 4 and 'DGASEQ' not in opt and SC == 'pre')
assert (SC == 'pre') or 73728 + 8192 * S <= 110592


def accr(k, n=4):
    return f'v[{ACCV + k}:{ACCV + k + n - 1}]' if ACC == 'vgpr' else f'a[{k}:{k + n - 1}]'


def rb(p, j, kh):
    k, b = RBLOC[p]
    return k, b + 48 * kh + 8 * j


# ---------------------------------------------------------------- per-tile pieces
def w_loads(t):
    """weights of tile t -> WB[t%NW]: 8 dwordx4 (kh, i, half), then the DTV SRD advance."""
    b = WB[t % NW]; out = []
    for kh in range(2):
        for i in range(2):
            for h in range(2):
                r = b + 16 * kh + 8 * i + 4 * h
                out.append(('W', t, [f'buffer_load_dwordx4 v[{r}:{r + 3}], v192, s[88:91], {"s92" if i else "0"} offen offset:{2048 * kh + 1024 * h}   // W({t}) kh{kh} i{i} h{h}']))
    out[-1][2].extend(['s_add_u32 s88, s88, 4096', 's_addc_u32 s89, s89, 0'])
    return out


def b_loads(t):
    """activations of tile t -> LDS stage t%S: 6 LDS-DMA (generated grBaseId order and m0/offset/soffset)."""
    st = t % S; out = []
    M0 = [0, 4096, 8192, 12160, 16256, 20352]; SO = ['0', 's57', 's58', '0', 's57', 's58']; OF = [0, 0, 0, 128, 128, 128]
    if 'DGASEQ' in opt:   # widerow diagnostic: (group, t, h) reads 1 KB piece 2t+h of the contiguous 8-row block
        M0 = [0, 4096, 8192, 12288 - 1024, 16384 - 1024, 20480 - 1024]; OF = [0, 0, 0, 1024, 1024, 1024]
    if WIDE:
        for a in range(3):
            for h in range(2):
                out.append(('B', t, [f's_add_u32 m0, s94, {BS[st] + 8192 * a + 4096 * h}',
                                     f'buffer_load_dwordx4 v{217 if h else 7}, s[sgprSrdB:sgprSrdB+3], {["0", "s57", "s58"][a]} offen offset:0 lds   // B({t}) a{a} h{h} (wide rows)']))
        out[-1][2].extend(['s_add_u32 s[sgprSrdB], s[sgprSrdB], 256', 's_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0'])
        return out
    for g in range(6):
        out.append(('B', t, [f's_add_u32 m0, s94, {BS[st] + M0[g]}',
                             f'buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], {SO[g]} offen offset:{OF[g]} lds   // B({t}) g{g}']
                    + (['s_mov_b32 m0, 0x30000'] if 'M0RESET' in opt else [])))
    out[-1][2].extend(['s_add_u32 s[sgprSrdB], s[sgprSrdB], ' + ('2048' if 'DGASEQ' in opt else '256'), 's_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0'])
    return out


def sc_loads(t):
    """per-tile scales of tile t (SC=tile): generated MXSA/MXSB dwordx4 LDS-DMA into scale stage t%S."""
    st = t % S
    return [('C', t, [f's_add_u32 m0, s95, {SCS[st]}',
                      f'buffer_load_dwordx4 v12, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds   // MXSA({t})',
                      's_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256', 's_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0']),
            ('C', t, [f's_add_u32 m0, s95, {SCS[st] + 4096}',
                      f'buffer_load_dwordx4 v15, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds   // MXSB({t})',
                      's_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256', 's_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0'])]


def reads(t):
    """LDS reads of tile t into RB[t%2] and the scale regs of parity t%2."""
    p, st = t % 2, t % S; out = []
    if SC == 'pre':
        if CS:
            ng = 4 if 'NEG' in opt else 0   # negative control: the other K half's weight scales
            out += [f'ds_read_u8 v{SAV[p]}, v198 offset:{8 * t + ng}   // SA({t}) K half 0 (compact)', f'ds_read_u8 v{220 + p}, v198 offset:{8 * t + 4 - ng}   // SA({t}) K half 1 (compact)']
        else:
            out.append(f'ds_read_b32 v{SAV[p]}, v198 offset:0   // SA({t})')
        out += [f'ds_read_b32 v{SBV[p][q]}, v199 offset:{5120 * q}   // SB({t}) group {q}' for q in range(3)]
        out[-1] = out[-1]  # address increments follow the reads
    else:
        out.append(f'ds_read_b32 v{SAV[p]}, v{200 + 2 * S + st} offset:0   // SA({t})')
        out += [f'ds_read_b32 v{SBV[p][q]}, v{200 + 3 * S + st} offset:{256 * q}   // SB({t}) group {q}' for q in range(3)]
    for kh in range(2):
        for j in range(6):
            k, base = rb(p, j, kh)
            off = 2048 * j + 12288 * kh
            if WIDE:   # row 16j + p, chunk 8kh + 4r + q (slot ^ p): base v[200 + 4(st//2) + 2kh + r], offset 24576 (st%2) + 4096 j
                off = 24576 * (st % 2) + 4096 * j
                out.append(f'ds_read_b128 {k}[{base}:{base + 3}], v{200 + 4 * (st // 2) + 2 * kh} offset:{off}   // B({t}) j{j} kh{kh} r0')
                out.append(f'ds_read_b128 {k}[{base + 4}:{base + 7}], v{200 + 4 * (st // 2) + 2 * kh + 1} offset:{off}   // B({t}) j{j} kh{kh} r1')
                continue
            out.append(f'ds_read_b128 {k}[{base}:{base + 3}], v{200 + st} offset:{off}   // B({t}) j{j} kh{kh} r0')
            out.append(f'ds_read_b128 {k}[{base + 4}:{base + 7}], v{200 + S + st} offset:{off}   // B({t}) j{j} kh{kh} r1')
    if SC == 'pre':
        if not CS: out.append('v_add_u32 v198, 256, v198')
        out.append('v_add_u32 v199, 256, v199')
    return out


def mfmas(t):
    p = t % 2; wb = WB[t % NW]; out = []
    if t >= int(opt.get('SKIPMF', 99)):   # diagnostic: drop the MFMAs of tiles >= SKIPMF
        return ['s_nop 0'] * 24
    for kh in range(2):
        for j in range(6):
            for i in range(2):
                k, base = rb(p, j, kh)
                a = 8 * j + 4 * i
                c = accr(a)
                out.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 {accr(a)}, v[{wb + 16 * kh + 8 * i}:{wb + 16 * kh + 8 * i + 7}], '
                           f'{k}[{base}:{base + 7}], {c}, v{(SAV[p], 220 + p)[kh] if CS else SAV[p]}, v{SBV[p][j // 2]} op_sel:[{0 if CS else i},{j % 2}] op_sel_hi:[{0 if CS else kh},{kh}] cbsz:0 blgp:0')
    return out


def iter_loads(t):
    """VMEM ops issued in iteration t (t may be negative: prologue iterations)."""
    ops = []
    if BPAIR > 1:   # groups [t+S-BPAIR+1, t+S] at t % BPAIR == 0; the prologue loads tiles 0 .. S-BPAIR
        if t >= 0 and t % BPAIR == 0:
            for k in range(t + S - BPAIR + 1, t + S + 1):
                if k < NT:
                    ops += b_loads(k)
        elif t < 0 and t + S <= S - BPAIR:
            ops += b_loads(t + S)
    elif 0 <= t + S < NT:
        if SC == 'tile':
            ops += sc_loads(t + S)
        ops += b_loads(t + S)
    if 0 <= t + D < NT:
        ops = (w_loads(t + D) + ops) if 'WFIRST' in opt else (ops + w_loads(t + D))   # rotgap WFIRST: weights before activations
    return ops


# ---------------------------------------------------------------- simulation of the issue order
class Sim:
    def __init__(self):
        self.seq = []   # (kind, tile)
    def issue(self, op):
        self.seq.append((op[0], op[1]))
    def vmcnt(self, need):
        """outstanding count allowed so that every op matching need(kind, tile) has completed."""
        last = max((k for k, o in enumerate(self.seq) if need(*o)), default=-1)
        return len(self.seq) - 1 - last


sim = Sim()


def emit_iteration(t, code):
    """iteration t: wait/barrier, reads of t+1, MFMAs of t interleaved with this iteration's loads."""
    need = lambda k, tt: (k == 'W' and tt <= t) or (k in 'BC' and tt <= t + 1) or k == 'P'
    n = sim.vmcnt(need)
    code.append(f'/* K tile {t} */')
    code.append(f's_waitcnt vmcnt({0 if "VM0" in opt else min(n, 63)}) lgkmcnt(0)')
    if t + 1 < NT:
        code.append('s_barrier')
    rd = reads(t + 1) if t + 1 < NT else []
    ld = iter_loads(t)
    mf = mfmas(t)
    li = 0
    if 'EVEN' in opt and ld:   # loads spread evenly over MFMAs LSTART..23
        slots = [LSTART + (k * (len(mf) - LSTART)) // len(ld) for k in range(len(ld))]
    else:
        slots = [LSTART + k * LEVERY for k in range(len(ld))]
    for m, ins in enumerate(mf):
        code.append(ins)
        code.extend(rd[RSPLIT * m:RSPLIT * (m + 1)])
        while li < len(ld) and slots[li] <= m:
            code.extend(ld[li][2]); sim.issue(ld[li]); li += 1
    code.extend(rd[RSPLIT * len(mf):])
    while li < len(ld):
        code.extend(ld[li][2]); sim.issue(ld[li]); li += 1


# ---------------------------------------------------------------- setup + prologue
code = (['s_mul_i32 s90, s2, 640                  // compact weight scales: SrdMXSA = MXSA + 640 tile (4 groups x 160 B)', 's_add_u32 s80, s22, s90', 's_addc_u32 s81, s23, 0'] if CS else []) + ['/* n2048b emitted K loop: ' + ' '.join(f'{k}={v}' for k, v in sorted(dict(S=S, D=D, SC=SC, ACC=ACC, U=U, NLOOP=NLOOP, RPM=RSPLIT, LSTART=LSTART, LEVERY=LEVERY).items())) + ' */',
        's_mov_b64 s[88:89], s[sgprSrdA:sgprSrdA+1]', 's_mov_b32 s90, 0x80000000', 's_mov_b32 s91, s[sgprSrdA+3]',
        's_lshl_b32 s92, s[sgprStrideA0I], 4               // 16*K bytes per 16-row group',
        'v_readfirstlane_b32 s93, v0', 's_lshr_b32 s93, s93, 6                          // wave',
        'v_lshrrev_b32 v192, 6, v0',
        'v_lshlrev_b32 v192, 1, v192', 'v_mul_lo_u32 v192, s92, v192',
        'v_and_b32 v193, 63, v0', 'v_lshrrev_b32 v191, 4, v193', 'v_lshlrev_b32 v191, 8, v191',
        'v_and_b32 v193, 15, v193', 'v_lshlrev_b32 v193, 4, v193',
        'v_add3_u32 v192, v192, v193, v191                    // 2w*16K + 256*(l/16) + 16*(l%16)',
        's_lshl_b32 s94, s93, 10                           // B LDS-DMA wave base (1 KB per wave)',
        's_lshl_b32 s95, s93, 10                           // scale LDS-DMA wave base']
if 'DGASEQ' in opt:   # widerow diagnostic (wrong output): lane 16l from the 8-row block's first row (pieces in b_loads)
    code += ['v_readfirstlane_b32 s99, v7', 's_nop 4', 's_and_b32 s99, s99, 0xffffff80', 'v_and_b32 v7, 63, v0', 'v_lshl_add_u32 v7, v7, 4, s99']
early_w = set()
if 'EARLYW' in opt:   # weight loads of the prologue iterations first (they only need the weight SRD)
    for t in range(-S, 0):
        for op in iter_loads(t):
            if op[0] == 'W':
                code.extend(op[2]); sim.issue(op); early_w.add(op[2][0])
if WIDE:   # copy lane addresses v7 (rows 32a + 4w + l/16) / v217 (+16 rows); read bases v[200 + 4hi + 2kh + r]
    code += ['v_and_b32 v193, 63, v0', 'v_lshrrev_b32 v191, 4, v193', 'v_lshl_add_u32 v191, s93, 2, v191   // r16 = 4w + l/16',
             'v_and_b32 v193, 15, v193', 'v_xor_b32 v218, v193, v191', 'v_mul_lo_u32 v7, v191, s28', 'v_lshl_add_u32 v7, v218, 4, v7   // r16*K + 16(l%16 ^ r16)',
             'v_add_u32 v217, 0x14000, v7                    // + 16 rows (K = 5120)',
             'v_and_b32 v191, 63, v0', 'v_lshrrev_b32 v191, 4, v191   // q = l/16', 'v_lshlrev_b32 v219, 8, v193   // 256 p']
    for hi in range((S + 1) // 2):
        for kh in range(2):
            for r in range(2):
                code += [f'v_add_u32 v218, {8 * kh + 4 * r}, v191', 'v_xor_b32 v218, v218, v193', 'v_lshlrev_b32 v218, 4, v218',
                         f'v_add_u32 v{200 + 4 * hi + 2 * kh + r}, v218, v219'] + ([f'v_add_u32 v{200 + 4 * hi + 2 * kh + r}, {49152 * hi}, v{200 + 4 * hi + 2 * kh + r}'] if hi else [])
else:
  for s in range(S):   # B LDS read bases per stage (generated v8/v10 are relative to 0x8000)
      code += [f'v_add_u32 v{200 + s}, {BS[s] - 0x8000}, v8', f'v_add_u32 v{200 + S + s}, {BS[s] - 0x8000}, v10']
if SC == 'tile':     # generated scale LR: A = slot + 256*w + 4l (wave 0's copy), B = slot + 4l
    code += ['v_and_b32 v197, 63, v0', 'v_lshlrev_b32 v197, 2, v197', 's_lshl_b32 s96, s93, 8']
    for s in range(S):
        code += [f'v_add_u32 v{200 + 2 * S + s}, {SCS[s]}, v197', f'v_add_u32 v{200 + 2 * S + s}, s96, v{200 + 2 * S + s}',
                 f'v_add_u32 v{200 + 3 * S + s}, {SCS[s] + 4096}, v197']
    assert 200 + 4 * S <= 256
else:                # panels: A = PA + 5120*w + 4l, B = PB + 4l (+5120*q)
    code += ['v_and_b32 v197, 63, v0', 'v_lshlrev_b32 v197, 2, v197', 's_mul_i32 s96, s93, 5120',
             f'v_add_u32 v198, {PA}, v197', 'v_add_u32 v198, s96, v198', f'v_add_u32 v199, {PB}, v197',
             'v_and_b32 v197, 63, v0', 'v_lshlrev_b32 v197, 4, v197   // panel LDS-DMA lane offset 16*l']
    # weight scales: wave w loads its group (5 x 1 KB); token scales: chunk k (0..14) by wave k % 4.
    # All panel addresses are computed into v208..v216 first (no VALU write right before its VMEM use).
    code += [f'v_add_u32 v{208 + k}, {1024 * k}, v197' for k in range(5)] + [f'v_add_u32 v{208 + k}, s96, v{208 + k}' for k in range(5)]
    # whole-panel SRD limits (the generated limits only cover one K tile of the last 32-row group)
    code += [('s_mov_b32 s[sgprSrdMXSA+2], 640                // compact: 4 groups x 160 B' if CS else 's_mov_b32 s[sgprSrdMXSA+2], 20480                // 4 weight-row groups x 5120'),
             's_mul_i32 s98, s[sgprWorkGroup1], 96', 's_sub_u32 s98, s[sgprSizesFree+1], s98', 's_min_u32 s98, s98, 96',
             's_add_u32 s98, s98, 31', 's_lshr_b32 s98, s98, 5', 's_mul_i32 s[sgprSrdMXSB+2], s98, 5120   // valid token groups x 5120']
    code += ['s_lshl_b32 s97, s93, 10']
    for r in range(4):
        code += [f's_add_u32 s98, s97, {4096 * r}', 's_cmp_lt_u32 s98, 15360', 's_cselect_b32 s98, s98, 0x7fffff00   // chunk 15: out of range',
                 f'v_add_u32 v{213 + r}, s98, v197']
    pl = []
    if CS:   # one dword LDS-DMA per wave: bytes 160 w .. +255 of the tile's compact rows -> PA + 256 w
        code += ['v_and_b32 v208, 63, v0', 'v_lshlrev_b32 v208, 2, v208', 's_mul_i32 s98, s93, 160', 'v_add_u32 v208, s98, v208   // 160 w + 4 l',
                 's_lshl_b32 s99, s93, 8', 'v_and_b32 v198, 63, v0', 'v_lshrrev_b32 v198, 4, v198', 'v_add_u32 v198, s99, v198',
                 f'v_add_u32 v198, {PA}, v198   // SA read: PA + 256 w + l/16 (compact)']
        pl.append(('P', -1, [f's_add_u32 m0, s99, {PA}', 'buffer_load_dword v208, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds   // SA compact row']))
    for k in ([] if CS else range(5)):
        pl.append(('P', -1, [f's_add_u32 m0, s96, {PA + 1024 * k}',
                             f'buffer_load_dwordx4 v{208 + k}, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds   // SA panel {k}']))
    for r in range(4):  # wave w issues round r for chunk 4r + w (chunk 15 is out of range)
        pl.append(('P', -1, [f's_add_u32 m0, s97, {PB + 4096 * r}',
                             f'buffer_load_dwordx4 v{213 + r}, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds   // SB panel round {r}']))
    for op in pl:
        code.extend(op[2]); sim.issue(op)
for t in range(-S, 0):
    for op in iter_loads(t):
        if op[2][0] in early_w:
            continue
        code.extend(op[2]); sim.issue(op)
code += ([f'v_accvgpr_write_b32 a{k}, 0' for k in range(48)] if ACC == 'agpr' else [f'v_mov_b32 v{ACCV + k}, 0' for k in range(48)])
n0 = sim.vmcnt(lambda k, tt: (k in 'BC' and tt <= 0) or k == 'P')
code += [f's_waitcnt vmcnt({0 if "VM0" in opt else n0})', 's_barrier'] + reads(0)
# ---------------------------------------------------------------- loop + tail
loop_code, waits = [], {}
for t in range(NT):
    if t < T_LOOP:
        c = t % U
        body = []
        emit_iteration(t, body)
        if t < U:
            loop_code.append(body)
        else:
            # copies must be identical except for vmcnt values; keep the smallest (most conservative) count
            assert len(body) == len(loop_code[c])
            for k, (x, y) in enumerate(zip(body, loop_code[c])):
                if x.startswith('/*') or x.split('//')[0].strip() == y.split('//')[0].strip():
                    continue
                mx, my = re.match(r's_waitcnt vmcnt\((\d+)\)(.*)$', x), re.match(r's_waitcnt vmcnt\((\d+)\)(.*)$', y)
                assert mx and my and mx.group(2) == my.group(2), f'loop copy {c} differs at tile {t}: {x} / {y}'
                loop_code[c][k] = f's_waitcnt vmcnt({min(int(mx.group(1)), int(my.group(1)))}){mx.group(2)}'
    else:
        if t == T_LOOP:
            if NLOOP:
                code += ['s_mov_b32 s97, %d' % NLOOP, 'label_N8_Loop:']
                for b in loop_code:
                    code += b
                code += ['s_sub_u32 s97, s97, 1', 's_cmp_eq_u32 s97, 0', 's_cbranch_scc0 label_N8_Loop']
        body = []
        emit_iteration(t, body)
        code += body
if T_LOOP == NT:
    raise SystemExit('no tail?')
code += ['label_SkipPreloopGR:']

if 'NOPM0' in opt:
    code = [x + ('\ns_nop 4' if x.startswith(('s_add_u32 m0', 's_mov_b32 m0')) else '') for x in code]
# ---------------------------------------------------------------- splice
L = open(src).read().split('\n')
i0 = L.index('/* PRELOOP start */'); i1 = L.index('label_SkipToEnd:')
keep = [l for l in L[i0 + 1:i1] if l.startswith('.set')]
out = L[:i0 + 1] + code + keep + L[i1:]
if 'NOLOOP' in opt:  # diagnostic: generated loop kept, only the epilogue/header edits
    out = L
t = '\n'.join(out)
# epilogue: accumulators already in VGPRs, staging relocated past the loop's LDS
if ACC == 'vgpr':
    a0 = t.index('/* n2048b: direct lean store'); a1 = t.index('s_endpgm', a0)
    blk, n = re.subn(r'v_accvgpr_read_b32 v(\d+), acc(\d+)', lambda m: f'v_mov_b32 v{m.group(1)}, v{ACCV + int(m.group(2))}', t[a0:a1])
    assert n == 48, n
    if 'FASTEPI' in opt:   # convert straight from the accumulator VGPRs, no copies or s_nop (address setup precedes the reads)
        blk = re.sub(r'v_mov_b32 v(\d+), v(\d+)\n', '', blk)
        blk = blk.replace('s_nop 7\ns_nop 7\n', '')
        blk, n2 = re.subn(r'v_cvt_pk_bf16_f32 v(\d+), v(\d+), v(\d+)',
                          lambda m: f'v_cvt_pk_bf16_f32 v{m.group(1)}, v{int(m.group(2)) - 120 + ACCV}, v{int(m.group(3)) - 120 + ACCV}', blk)
        assert n2 == 24, n2
    t = t[:a0] + blk + t[a1:]
if 'STAGE' in opt:
    t = t.replace('// + 64*w bytes', f'// + 64*w bytes\nv_add_u32 v194, {STG}, v194', 1)
    t = t.replace('// LDS read address (k = 0)', f'// LDS read address (k = 0)\nv_add_u32 v197, {STG}, v197', 1)
t = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', t)
t = re.sub(r'\.amdhsa_next_free_vgpr \d+', f'.amdhsa_next_free_vgpr {256 + (144 if ACC == "agpr" else 240)}', t)
t = re.sub(r'\.group_segment_fixed_size: +131072', f'.group_segment_fixed_size:   {LDS}', t)
open(dst, 'w').write(t)
print(dst, dict(S=S, D=D, SC=SC, ACC=ACC, U=U, NLOOP=NLOOP, T_LOOP=T_LOOP), 'lines', len(code))
