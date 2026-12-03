#!/usr/bin/env python3
"""n2048b: Stream-K over all 256 CUs for the n2048b kernel (beyond FlyDSL), hand-written assembly.

usage: emit_sk.py SRC.s DST.s [opts]     SRC: n8-ds2.s (generated MT128x96x256 kernel header + direct store)

hipBLASLt M=1152 (weights, 9 tiles of 128) x N=2048 (tokens, 22 tiles of 96) x K=5120 (20 K tiles of 256):
198 tiles x 20 = 3960 K-tile iterations. 256 workgroups; workgroup range r gets the contiguous iterations
[15r + min(r,120), +15 or 16) of the tile sequence (equal chunks, 120 ranges of 16, 136 of 15). Every tile then has
exactly 2 parts (part 0 = its first K tiles, part 1 = the rest), held by ranges r and r+1; 140 ranges span two
tiles. Range r = (wg % 8) * 32 + wg / 8, so each XCD (wg % 8) works on 32 consecutive ranges (~25 consecutive
tiles), in the tile order of the data-parallel kernel (tile sequence index -> (wg0, wg1) = (t % 9, t / 9), WGM 8).

K loop: the n2048b loop (one barrier per K tile, S=3 activation LDS stages, weights D=2 K tiles ahead, per-tile
scales), 16 iterations; each load stream (weights, activations + scales) switches its buffer base to the second
tile when its iteration index reaches len1 and loads out of range (records 0) past n. At iteration len1 the
accumulators are moved to a[192:239] and zeroed (out-of-line block). Ranges of 15 skip the MFMAs of iteration 15.

Fixup (last arrival, deterministic): for each segment, every wave stores its 48 FP32 accumulators to the
workspace slot (tile, part) (system scope), waits, barrier, one lane adds 1 to the tile's counter (returning
atomic). The second arrival resets the counter, reloads the other part in parallel (12 dwordx4 per lane), adds
(v_pk_add_f32; two parts, so the sum does not depend on the arrival order) and writes the tile with the
LDS-staged whole-line store. Output is deterministic; it is not bitwise equal to the unsplit kernel.
Launch: grid 256, the captured kernarg (A, B, MXSA, MXSB, D, ldd, workspace, flags); everything else hard-coded.
opts: MIDSTORE (segment-1 partial stored mid-loop), XCDLOCAL (L2-scope exchange for same-XCD pairs) [later steps].
"""
import re, sys, math
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
S, D = 3, 2
NW = D + 1
NT = 16                     # iterations per workgroup (ranges of 15 run a null 16th)
U = math.lcm(S, NW, 2)
NLOOP = (NT - S) // U
T_LOOP = NLOOP * U
WB = [20, 160, 224]
RBLOC = [('v', 52), ('a', 48)]
SAV = [18, 19]
SBV = [[148, 149, 150], [151, 152, 153]]
BS = [24576 * s for s in range(S)]
SCS = [73728 + 8192 * s for s in range(S)]
STG = 110592                # output staging
BCAST = 136704              # arrival broadcast dword
STASH = 192                 # a[192:239]: segment-1 accumulators
RSPLIT, LSTART = 2, 1


def rb(p, j, kh):
    k, b = RBLOC[p]
    return k, b + 48 * kh + 8 * j


# ---------------------------------------------------------------- per-iteration pieces
def w_loads(i):
    b = WB[i % NW]; out = []
    for kh in range(2):
        for ii in range(2):
            for h in range(2):
                r = b + 16 * kh + 8 * ii + 4 * h
                out.append(('W', i, [f'buffer_load_dwordx4 v[{r}:{r + 3}], v192, s[88:91], {"s92" if ii else "0"} offen offset:{2048 * kh + 1024 * h}   // W({i})']))
    out[-1][2].extend(['s_add_u32 s88, s88, 4096', 's_addc_u32 s89, s89, 0',
                       's_add_u32 s60, s60, 1', 's_cmp_eq_u32 s60, s42', 's_cselect_b64 s[88:89], s[50:51], s[88:89]   // weights: second tile',
                       's_cmp_eq_u32 s60, s41', 's_cselect_b32 s90, 0, s90   // past n: out of range'])
    return out


def sc_loads(i):
    st = i % S
    return [('C', i, [f's_add_u32 m0, s95, {SCS[st]}',
                      f'buffer_load_dwordx4 v12, s[80:83], 0 offen offset:0 lds   // MXSA({i})',
                      's_add_u32 s80, s80, 256', 's_addc_u32 s81, s81, 0']),
            ('C', i, [f's_add_u32 m0, s95, {SCS[st] + 4096}',
                      f'buffer_load_dwordx4 v15, s[84:87], 0 offen offset:0 lds   // MXSB({i})',
                      's_add_u32 s84, s84, 256', 's_addc_u32 s85, s85, 0'])]


def b_loads(i):
    st = i % S; out = []
    M0 = [0, 4096, 8192, 12160, 16256, 20352]; SO = ['0', 's63', 's64', '0', 's63', 's64']; OF = [0, 0, 0, 128, 128, 128]
    for g in range(6):
        out.append(('B', i, [f's_add_u32 m0, s94, {BS[st] + M0[g]}',
                             f'buffer_load_dwordx4 v7, s[76:79], {SO[g]} offen offset:{OF[g]} lds   // B({i}) g{g}']))
    out[-1][2].extend(['s_add_u32 s76, s76, 256', 's_addc_u32 s77, s77, 0', 's_add_u32 s61, s61, 1',
                       's_cmp_eq_u32 s61, s42',
                       's_cselect_b64 s[76:77], s[52:53], s[76:77]', 's_cselect_b32 s78, s58, s78',
                       's_cselect_b64 s[80:81], s[54:55], s[80:81]', 's_cselect_b64 s[84:85], s[56:57], s[84:85]',
                       's_cselect_b32 s86, s59, s86   // activations and scales: second tile',
                       's_cmp_eq_u32 s61, s41', 's_cselect_b32 s78, 0, s78', 's_cselect_b32 s82, 0, s82',
                       's_cselect_b32 s86, 0, s86   // past n: out of range'])
    return out


def reads(i):
    p, st = i % 2, i % S; out = []
    out.append(f'ds_read_b32 v{SAV[p]}, v{200 + 2 * S + st} offset:0')
    out += [f'ds_read_b32 v{SBV[p][q]}, v{200 + 3 * S + st} offset:{256 * q}' for q in range(3)]
    for kh in range(2):
        for j in range(6):
            k, base = rb(p, j, kh)
            off = 2048 * j + 12288 * kh
            out.append(f'ds_read_b128 {k}[{base}:{base + 3}], v{200 + st} offset:{off}')
            out.append(f'ds_read_b128 {k}[{base + 4}:{base + 7}], v{200 + S + st} offset:{off}')
    return out


def mfmas(i):
    p = i % 2; wb = WB[i % NW]; out = []
    for kh in range(2):
        for j in range(6):
            for ii in range(2):
                k, base = rb(p, j, kh)
                a = 8 * j + 4 * ii
                out.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{wb + 16 * kh + 8 * ii}:{wb + 16 * kh + 8 * ii + 7}], '
                           f'{k}[{base}:{base + 7}], a[{a}:{a + 3}], v{SAV[p]}, v{SBV[p][j // 2]} op_sel:[{ii},{j % 2}] op_sel_hi:[{kh},{kh}] cbsz:0 blgp:0')
    return out


def iter_loads(i):
    ops = []
    if 0 <= i + S < NT:
        ops += sc_loads(i + S) + b_loads(i + S)
    if 0 <= i + D < NT:
        ops += w_loads(i + D)
    return ops


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, op):
        self.seq.append((op[0], op[1]))
    def vmcnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(*o)), default=-1)
        return len(self.seq) - 1 - last


sim = Sim()
lab = [0]


def L(name):
    lab[0] += 1
    return f'label_SK_{name}_{lab[0]}'


def emit_iteration(i, code):
    n = sim.vmcnt(lambda k, tt: (k == 'W' and tt <= i) or (k in 'BC' and tt <= i + 1))
    code.append(f'/* iteration {i} */')
    code.append(f's_waitcnt vmcnt({min(n, 63)}) lgkmcnt(0)')
    if i + 1 < NT:
        code.append('s_barrier')
    if True:   # segment boundary: accumulators of the first tile -> a[192:239], zeroed (out of line)
        lk = L('nb')
        code += ['s_cmp_eq_u32 s65, s66', f's_cbranch_scc0 {lk}', 's_swappc_b64 s[68:69], s[70:71]', f'{lk}:']
    code.append('s_add_u32 s65, s65, 1')
    rd = reads(i + 1) if i + 1 < NT else []
    ld = iter_loads(i)
    mf = mfmas(i)
    skip = None
    if i == NT - 1:   # ranges of 15: no 16th iteration
        skip = L('null')
        code += ['s_cmp_eq_u32 s41, 15', f's_cbranch_scc1 {skip}']
    li = 0
    slots = [LSTART + k for k in range(len(ld))]
    for m, ins in enumerate(mf):
        code.append(ins)
        code.extend(rd[RSPLIT * m:RSPLIT * (m + 1)])
        while li < len(ld) and slots[li] <= m:
            code.extend(ld[li][2]); sim.issue(ld[li]); li += 1
    code.extend(rd[RSPLIT * len(mf):])
    while li < len(ld):
        code.extend(ld[li][2]); sim.issue(ld[li]); li += 1
    if skip:
        code.append(f'{skip}:')


def tile_map(t, w0, w1, tmp):
    """tile sequence index t (SGPR) -> WG0 (weight tile), WG1 (token tile): (t % 9, t / 9), then WGM 8 over 22."""
    a, b, c, d = tmp
    g6, gd = L('g6'), L('gd')
    return [f's_mul_hi_u32 {a}, {t}, 0x1c71c71d', f's_mul_i32 {b}, {a}, 9', f's_sub_u32 {b}, {t}, {b}   // wg0, {a} = wg1',
            f's_lshr_b32 {c}, {a}, 3', f's_and_b32 {d}, {a}, 7', f's_mul_i32 {d}, {d}, 9', f's_add_u32 {d}, {d}, {b}   // serial',
            f's_cmp_lt_u32 {c}, 2', f's_cbranch_scc0 {g6}',
            f's_lshr_b32 {w0}, {d}, 3', f's_and_b32 {w1}, {d}, 7', f's_branch {gd}',
            f'{g6}:', f's_mul_hi_u32 {w0}, {d}, 0x2aaaaaab', f's_mul_i32 {a}, {w0}, 6', f's_sub_u32 {w1}, {d}, {a}',
            f'{gd}:', f's_lshl_b32 {c}, {c}, 3', f's_add_u32 {w1}, {w1}, {c}']


# ---------------------------------------------------------------- prologue
P = ['label_Preload_Offset_Start:', 'label_common_kernel_entry:',
     '/* n2048b Stream-K (emit_sk.py): launch-specific prologue */',
     's_load_dwordx4 s[24:27], s[0:1], 0x2c              // dw11 MXSA hi, dw12-13 B, dw14 MXSB lo',
     's_load_dword s33, s[0:1], 0x3c                    // dw15 MXSB hi',
     's_load_dwordx2 s[36:37], s[0:1], 0x60             // flags',
     's_load_dwordx2 s[34:35], s[0:1], 0x88             // workspace',
     's_load_dwordx2 s[38:39], s[0:1], 0x90             // D',
     's_load_dword s32, s[0:1], 0xa0                    // ldd',
     's_mov_b32 s28, s9', 's_mov_b32 s29, s7', 's_mov_b64 s[20:21], s[10:11]', 's_mov_b32 s22, s12',
     # range, start, n, tiles
     's_and_b32 s16, s13, 7', 's_lshl_b32 s16, s16, 5', 's_lshr_b32 s17, s13, 3', 's_add_u32 s40, s16, s17   // range r',
     's_mul_i32 s16, s40, 15', 's_min_u32 s17, s40, 120', 's_add_u32 s16, s16, s17   // first iteration',
     's_cmp_lt_u32 s40, 120', 's_cselect_b32 s41, 16, 15   // n',
     's_mul_hi_u32 s43, s16, 0xcccccccd', 's_lshr_b32 s43, s43, 4   // tile 1 (sequence index)',
     's_mul_i32 s17, s43, 20', 's_sub_u32 s45, s16, s17   // k1',
     's_sub_u32 s17, 20, s45', 's_min_u32 s42, s41, s17   // len1',
     's_add_u32 s44, s43, 1   // tile 2',
     's_cmp_eq_u32 s45, 0', 's_cselect_b32 s67, 0, 1   // part of tile 1 (0: first K tiles)',
     's_cmp_lt_u32 s42, s41', 's_cselect_b32 s66, s42, 99   // boundary iteration (99: one segment)']
P += tile_map('s43', 's46', 's47', ('s16', 's17', 's18', 's19'))
P += tile_map('s44', 's48', 's49', ('s16', 's17', 's18', 's19'))
P += ['s_lshl_b32 s63, s28, 5', 's_lshl_b32 s64, s28, 6', 's_lshl_b32 s92, s28, 4   // 32K, 64K, 16K',
      # weights SRD: A + WG0*128*K (+ 4096*k1)
      's_mul_i32 s16, s46, s28', 's_lshl_b32 s16, s16, 7', 's_lshl_b32 s17, s45, 12', 's_add_u32 s16, s16, s17',
      's_add_u32 s88, s20, s16', 's_addc_u32 s89, s21, 0', 's_mov_b32 s90, 0x80000000', 's_mov_b32 s91, Srd127_96',
      's_mul_i32 s16, s48, s28', 's_lshl_b32 s16, s16, 7', 's_add_u32 s50, s20, s16', 's_addc_u32 s51, s21, 0',
      # lane terms (as spec_prologue.py)
      'v_and_b32 v1, 63, v0', 'v_lshrrev_b32 v2, 6, v0',
      'v_lshrrev_b32 v3, 3, v1', 'v_and_b32 v4, 7, v1', 'v_bfe_u32 v5, v3, 1, 1', 'v_lshlrev_b32 v5, 2, v5', 'v_xor_b32 v4, v4, v5',
      'v_and_b32 v5, 1, v2', 'v_lshlrev_b32 v5, 1, v5', 'v_add_u32 v5, v4, v5', 'v_and_b32 v5, 3, v5', 'v_and_b32 v4, 4, v4',
      'v_or_b32 v5, v5, v4', 'v_lshl_add_u32 v3, v2, 3, v3', 'v_mul_lo_u32 v7, v3, s28', 'v_lshl_add_u32 v7, v5, 4, v7   // B GR offset',
      'v_and_b32 v3, 15, v1', 'v_lshrrev_b32 v4, 4, v1', 'v_lshrrev_b32 v5, 3, v3', 'v_lshl_add_u32 v4, v5, 1, v4', 'v_and_b32 v4, 3, v4',
      'v_bfe_u32 v5, v3, 1, 1', 'v_lshl_or_b32 v4, v5, 2, v4', 'v_lshlrev_b32 v3, 7, v3',
      'v_lshl_add_u32 v8, v4, 4, v3', 'v_xor_b32 v4, 4, v4', 'v_lshl_add_u32 v10, v4, 4, v3   // B LR offsets (stage-relative)',
      'v_lshrrev_b32 v3, 4, v1', 'v_mul_u32_u24 v3, 5120, v3', 'v_and_b32 v4, 15, v1', 'v_lshl_add_u32 v12, v4, 4, v3', 'v_mov_b32 v15, v12',
      'v_readfirstlane_b32 s93, v0', 's_lshr_b32 s93, s93, 6   // wave',
      's_lshl_b32 s94, s93, 10', 's_lshl_b32 s95, s93, 10', 's_lshl_b32 s96, s93, 8',
      'v_lshrrev_b32 v192, 6, v0', 'v_lshlrev_b32 v192, 1, v192', 'v_mul_lo_u32 v192, s92, v192',
      'v_and_b32 v193, 63, v0', 'v_lshrrev_b32 v191, 4, v193', 'v_lshlrev_b32 v191, 8, v191', 'v_and_b32 v193, 15, v193',
      'v_lshlrev_b32 v193, 4, v193', 'v_add3_u32 v192, v192, v193, v191   // weight lane offset']
for s in range(S):
    P += [f'v_add_u32 v{200 + s}, {BS[s]}, v8', f'v_add_u32 v{200 + S + s}, {BS[s]}, v10']
P += ['v_and_b32 v197, 63, v0', 'v_lshlrev_b32 v197, 2, v197']
for s in range(S):
    P += [f'v_add_u32 v{200 + 2 * S + s}, {SCS[s]}, v197', f'v_add_u32 v{200 + 2 * S + s}, s96, v{200 + 2 * S + s}',
          f'v_add_u32 v{200 + 3 * S + s}, {SCS[s] + 4096}, v197']
# fixup / store lane offsets (outside the reload registers v[168:215]): slot w*12288 + 16 l (+4096, +8192) in v221-v223; staging write/read; D (n*ldd + 8*mc)*2
P += ['v_and_b32 v1, 63, v0', 'v_lshlrev_b32 v3, 4, v1', 'v_lshrrev_b32 v2, 6, v0', 'v_mul_u32_u24 v4, 12288, v2',
      'v_add_u32 v221, v3, v4', 'v_add_u32 v222, 4096, v221', 'v_add_u32 v223, 8192, v221',
      'v_and_b32 v3, 15, v1', 'v_mul_u32_u24 v3, 272, v3', 'v_lshrrev_b32 v4, 4, v1', 'v_lshl_add_u32 v3, v4, 3, v3',
      'v_lshl_add_u32 v3, v2, 6, v3', f'v_add_u32 v216, {STG}, v3   // staging write',
      'v_lshl_add_u32 v3, v2, 6, v1   // q', 'v_lshrrev_b32 v4, 4, v3', 'v_and_b32 v5, 15, v3',
      'v_mul_u32_u24 v6, 272, v4', 'v_lshl_add_u32 v6, v5, 4, v6', f'v_add_u32 v217, {STG}, v6   // staging read',
      's_waitcnt lgkmcnt(0)',
      'v_mul_lo_u32 v6, v4, s32', 'v_lshl_add_u32 v6, v5, 3, v6', 'v_lshlrev_b32 v218, 1, v6   // D lane offset',
      's_mov_b32 s23, s24', 's_mov_b32 s24, s25', 's_mov_b32 s25, s26', 's_mov_b32 s26, s27', 's_mov_b32 s27, s33']


def b_srd(w1, base, rec, recc, mxsb):
    """B and MXSB SRD fields for token tile w1: base B + w1*96*K, records (min(96,N-96 w1)-1)*K+256,
    MXSB base + w1*15360, records (groups-1)*5120+256."""
    return [f's_mul_i32 s16, {w1}, 96', f's_mul_i32 s17, s16, s28', f's_add_u32 {base[0]}, s24, s17', f's_addc_u32 {base[1]}, s25, 0',
            's_sub_u32 s17, s29, s16', 's_min_u32 s17, s17, 96', 's_sub_u32 s18, s17, 1', 's_mul_i32 s18, s18, s28',
            f's_add_u32 {rec}, s18, 256', 's_add_u32 s17, s17, 31', 's_lshr_b32 s17, s17, 5', 's_sub_u32 s17, s17, 1',
            's_mul_i32 s17, s17, 5120', f's_add_u32 {recc}, s17, 256',
            f's_mul_i32 s17, {w1}, 15360', f's_add_u32 {mxsb[0]}, s26, s17', f's_addc_u32 {mxsb[1]}, s27, 0']


P += b_srd('s47', ('s76', 's77'), 's78', 's86', ('s84', 's85'))
P += ['s_lshl_b32 s16, s45, 8', 's_add_u32 s76, s76, s16', 's_addc_u32 s77, s77, 0', 's_add_u32 s84, s84, s16', 's_addc_u32 s85, s85, 0',
      's_mov_b32 s79, Srd127_96', 's_mov_b32 s87, Srd127_96',
      's_mul_i32 s17, s46, 20480', 's_add_u32 s80, s22, s17', 's_addc_u32 s81, s23, 0', 's_add_u32 s80, s80, s16', 's_addc_u32 s81, s81, 0',
      's_mov_b32 s82, 15616', 's_mov_b32 s83, Srd127_96']
P += b_srd('s49', ('s52', 's53'), 's58', 's59', ('s56', 's57'))
P += ['s_mul_i32 s17, s48, 20480', 's_add_u32 s54, s22, s17', 's_addc_u32 s55, s23, 0',
      's_mov_b32 s60, 0', 's_mov_b32 s61, 0', 's_mov_b32 s65, 0',
      's_getpc_b64 s[70:71]', 'label_SK_pc0:', 's_add_u32 s70, s70, label_SK_Stash - label_SK_pc0', 's_addc_u32 s71, s71, 0',
      's_mov_b32 m0, 0x30000']
P += [f'v_accvgpr_write_b32 a{k}, 0' for k in range(48)]
code = list(P)
for i in range(-S, 0):
    for op in iter_loads(i):
        code.extend(op[2]); sim.issue(op)
n0 = sim.vmcnt(lambda k, tt: k in 'BC' and tt <= 0)
code += [f's_waitcnt vmcnt({n0})', 's_barrier'] + reads(0)
loop_code = []
for i in range(NT):
    if i < T_LOOP:
        body = []
        emit_iteration(i, body)
        if i < U:
            loop_code.append(body)
        else:
            c = i % U
            for k, (x, y) in enumerate(zip(body, loop_code[c])):
                if x.split('//')[0].strip() == y.split('//')[0].strip() or x.startswith('/*'):
                    continue
                if x.startswith('label_') or 'label_SK_' in x:
                    continue
                mx, my = re.match(r's_waitcnt vmcnt\((\d+)\)(.*)$', x), re.match(r's_waitcnt vmcnt\((\d+)\)(.*)$', y)
                assert mx and my, (x, y)
                loop_code[c][k] = f's_waitcnt vmcnt({min(int(mx.group(1)), int(my.group(1)))}){mx.group(2)}'
    else:
        if i == T_LOOP and NLOOP:
            code += [f's_mov_b32 s97, {NLOOP}', 'label_SK_Loop:']
            for b in loop_code:
                code += b
            code += ['s_sub_u32 s97, s97, 1', 's_cmp_eq_u32 s97, 0', 's_cbranch_scc0 label_SK_Loop']
        body = []
        emit_iteration(i, body)
        code += body


# ---------------------------------------------------------------- fixup + store
def store_tile(w0, w1):
    """v[120:167] FP32 tile (acc layout) -> BF16, LDS-staged, 6 whole-row stores per lane (patch_direct 'stage')."""
    P_ = 272
    c = [f's_mul_i32 s8, {w1}, 96', 's_sub_u32 s9, s29, s8', 's_min_u32 s9, s9, 96', 's_mul_i32 s9, s9, s32', 's_lshl_b32 s14, s9, 1',
         's_mul_i32 s8, s8, s32', 's_mul_hi_u32 s9, s8, 2', 's_lshl_b32 s8, s8, 1', 's_add_u32 s12, s38, s8', 's_addc_u32 s13, s39, s9',
         's_mov_b32 s15, Srd127_96', f's_lshl_b32 s8, {w0}, 8', 'v_add_u32 v195, s8, v218', 's_mul_i32 s9, s32, 32']
    for j in range(6):
        for ii in range(2):
            k = 120 + 8 * j + 4 * ii
            p = 168 + 4 * j + 2 * ii
            c += [f'v_cvt_pk_bf16_f32 v{p}, v{k}, v{k + 1}', f'v_cvt_pk_bf16_f32 v{p + 1}, v{k + 2}, v{k + 3}',
                  f'ds_write_b64 v216, v[{p}:{p + 1}] offset:{16 * j * P_ + 32 * ii}']
    c += ['s_waitcnt lgkmcnt(0)', 's_barrier']
    c += [f'ds_read_b128 v[{168 + 4 * k}:{171 + 4 * k}], v217 offset:{16 * k * P_}' for k in range(6)]
    for k in range(6):
        c += [f's_waitcnt lgkmcnt({5 - k})'] + (['v_add_u32 v195, s9, v195'] if k else []) + \
             [f'buffer_store_dwordx4 v[{168 + 4 * k}:{171 + 4 * k}], v195, s[12:15], 0 offen offset:0']
    return c


def fixup(abase, tile, w0, w1, part):
    """last-arrival exchange of one segment's partial; AGPR a[abase:abase+47] holds it."""
    done = L('fdone')
    c = ['s_nop 7', 's_nop 7', 's_nop 7', 's_nop 7'] + [f'v_accvgpr_read_b32 v{120 + k}, a{abase + k}' for k in range(48)]
    c += [f's_lshl_b32 s16, {tile}, 1', f's_add_u32 s16, s16, {part}', 's_mul_i32 s16, s16, 49152',
          's_add_u32 s72, s34, s16', 's_addc_u32 s73, s35, 0', 's_mov_b32 s74, 49152', 's_mov_b32 s75, Srd127_96']
    c += [f'buffer_store_dwordx4 v[{120 + 4 * q}:{123 + 4 * q}], v{221 + q // 4}, s[72:75], 0 offen offset:{1024 * (q % 4)} sc0 sc1' for q in range(12)]
    c += ['s_waitcnt vmcnt(0)', 's_barrier',
          's_mov_b64 s[76:77], s[36:37]', 's_mov_b32 s78, 4096', 's_mov_b32 s79, Srd127_96', f's_lshl_b32 s17, {tile}, 2',
          'v_mov_b32 v219, 1', 'v_cmp_eq_u32 vcc, 0, v0', 's_and_saveexec_b64 s[18:19], vcc',
          'buffer_atomic_add v219, off, s[76:79], s17 offset:0 sc0 sc1', 's_waitcnt vmcnt(0)',
          f'v_mov_b32 v220, {BCAST}', 'ds_write_b32 v220, v219', 's_waitcnt lgkmcnt(0)', 's_mov_b64 exec, s[18:19]', 's_barrier',
          f'v_mov_b32 v220, {BCAST}', 'ds_read_b32 v219, v220', 's_waitcnt lgkmcnt(0)', 'v_readfirstlane_b32 s16, v219',
          's_cmp_eq_u32 s16, 0', f's_cbranch_scc1 {done}   // first arrival: the other part sums',
          'v_mov_b32 v219, 0', 'v_cmp_eq_u32 vcc, 0, v0', 's_and_saveexec_b64 s[18:19], vcc',
          'buffer_store_dword v219, off, s[76:79], s17 offset:0 sc0 sc1   // re-arm the counter', 's_mov_b64 exec, s[18:19]',
          f's_lshl_b32 s16, {tile}, 1', f's_xor_b32 s17, {part}, 1', 's_add_u32 s16, s16, s17', 's_mul_i32 s16, s16, 49152',
          's_add_u32 s72, s34, s16', 's_addc_u32 s73, s35, 0']
    c += [f'buffer_load_dwordx4 v[{168 + 4 * q}:{171 + 4 * q}], v{221 + q // 4}, s[72:75], 0 offen offset:{1024 * (q % 4)} sc0 sc1' for q in range(12)]
    c += ['s_waitcnt vmcnt(0)'] + [f'v_pk_add_f32 v[{120 + 2 * m}:{121 + 2 * m}], v[{120 + 2 * m}:{121 + 2 * m}], v[{168 + 2 * m}:{169 + 2 * m}]' for m in range(24)]
    c += store_tile(w0, w1) + [f'{done}:']
    return c


if 'NOFIX' in opt:   # diagnostic bound: no partial exchange, the last segment's accumulators stored as the tile (wrong)
    code += ['s_cmp_lt_u32 s42, s41', 's_cbranch_scc0 label_SK_NF', 's_mov_b32 s46, s48', 's_mov_b32 s47, s49', 'label_SK_NF:',
             's_nop 7', 's_nop 7', 's_nop 7', 's_nop 7'] + [f'v_accvgpr_read_b32 v{120 + k}, a{k}' for k in range(48)] + store_tile('s46', 's47') + ['s_endpgm']
code += ['/* Stream-K fixup */', 's_cmp_lt_u32 s42, s41', 's_cbranch_scc0 label_SK_One']
code += fixup(STASH, 's43', 's46', 's47', 's67')
code += ['s_mov_b32 s43, s44', 's_mov_b32 s46, s48', 's_mov_b32 s47, s49', 's_mov_b32 s67, 0', 'label_SK_One:']
code += fixup(0, 's43', 's46', 's47', 's67')
code += ['s_waitcnt vmcnt(0)', 's_endpgm']
# out-of-line boundary block
code += ['label_SK_Stash:', 's_nop 7', 's_nop 7', 's_nop 7', 's_nop 7']
code += [f'v_accvgpr_mov_b32 a{STASH + k}, a{k}' for k in range(48)] + ['s_nop 1']
code += [f'v_accvgpr_write_b32 a{k}, 0' for k in range(48)] + ['s_nop 1', 's_setpc_b64 s[68:69]']

# ---------------------------------------------------------------- splice
Ls = open(src).read().split('\n')
i0 = Ls.index('label_Preload_Offset_Start:')
i1 = Ls.index('label_SkipToEnd:')
i2 = next(k for k in range(i1, len(Ls)) if Ls[k].strip() == 's_endpgm')
removed = Ls[i0:i2 + 1]
keep = [l for l in removed if l.startswith('.set')]
keep += [l.split('//')[0].strip() for l in removed if l.startswith('label_') and l.split('//')[0].strip().endswith(':')
         and not l.startswith(('label_common_kernel_entry', 'label_Preload_Offset_Start'))]
out = Ls[:i0] + code + keep + Ls[i2 + 1:]
t = '\n'.join(out)
t = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', '.amdhsa_group_segment_fixed_size 139264', t)
t = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 496', t)
t = re.sub(r'\.group_segment_fixed_size: +131072', '.group_segment_fixed_size:   139264', t)
open(dst, 'w').write(t)
print(dst, dict(NT=NT, U=U, NLOOP=NLOOP, T_LOOP=T_LOOP), 'lines', len(code))
