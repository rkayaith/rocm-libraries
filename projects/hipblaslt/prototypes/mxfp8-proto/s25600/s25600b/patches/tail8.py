#!/usr/bin/env python3
"""tail8.py IN.s OUT.s MODE [neg]: s25600b epilogue overlapped with the last K tile (asm prototype).

IN: lean8.py output with `wide spp` (straight lean store). The last K iteration keeps its loads/waits and the 4
K-half-0 MFMAs; the store addresses are computed at the start of that iteration; each 16x16 accumulator block is
converted to BF16 (alpha*acc + 0.0, as the lean store) as soon as its last MFMA has retired, between the remaining
K-half-1 MFMAs (FlyDSL's compiled epilogue converts and stages each block right after its last MFMA).
MODE lds : blocks staged in the LDS tile as wide-output-store (272-B pitch), one barrier, 2 x 16-B whole-line stores.
MODE perm: no LDS and no barrier: v_permlane16_swap pairs the two 16-row blocks of each token block so every lane
           holds 8 consecutive M values (16 B) of one token row; 2 x buffer_store_dwordx4 per lane, each token row
           gets the wave's 64 contiguous bytes.
neg: negative control, the two M blocks of token block 0 swapped.
"""
import re, sys

src, dst, MODE = sys.argv[1], sys.argv[2], sys.argv[3]
NEG = 'neg' in sys.argv[4:]
assert MODE in ('lds', 'perm')
L = open(src).read().split('\n')
idx = lambda pred, s=0: next(i for i in range(s, len(L)) if pred(L[i]))
h = idx(lambda l: l.startswith('/* ===== s25600 DTV fast path:'))
NT = int(re.search(r'NTILES=(\d+)', L[h]).group(1))
last = idx(lambda l: l == f'/* DTV iteration {NT - 1} */', h)
lean = idx(lambda l: l.startswith('/* lean epilogue, straight to the store'), last)
endp = idx(lambda l: l.startswith('s_endpgm'), lean)
body = L[last + 1:lean]
mf = [i for i, l in enumerate(body) if l.startswith('v_mfma')]
assert len(mf) == 8
k1 = mf[4:]
assert body[k1[0] - 1] == 's_waitcnt lgkmcnt(0)'
acc = [int(re.search(r'acc\[(\d+):', body[i]).group(1)) for i in k1]
assert acc == [0, 8, 4, 12], acc
CB, PT = 73728, 272
H = ['/* s25600b tail: store addresses for the overlapped epilogue */',
     's_mul_i32 s89, s[sgprWorkGroup1], 32', 's_mul_i32 s89, s89, s[sgprStrideD1J]', 's_mul_i32 s90, s[sgprWorkGroup0], 128',
     's_add_u32 s89, s89, s90', 's_lshl_b32 s89, s89, 1', 's_add_u32 s92, s[sgprAddressD], s89', 's_addc_u32 s93, s[sgprAddressD+1], 0',
     's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96', 's_lshl_b32 s89, s[sgprStrideD1J], 5 // 16 token rows in bytes',
     'v_and_b32 v36, 15, v[vgprSerial] // token n', 'v_bfe_u32 v37, v[vgprSerial], 4, 2 // lane row r', 'v_lshrrev_b32 v38, 6, v[vgprSerial] // wave']
if MODE == 'lds':
    H += [f'v_mul_u32_u24 v48, {PT}, v36', 'v_lshl_add_u32 v48, v38, 6, v48', 'v_lshl_add_u32 v48, v37, 3, v48', f'v_add_u32 v48, {CB}, v48 // LDS write',
          'v_lshrrev_b32 v36, 4, v[vgprSerial] // row (0..15)', 'v_and_b32 v37, 15, v[vgprSerial] // 16-B chunk',
          f'v_mul_u32_u24 v49, {PT}, v36', 'v_lshl_add_u32 v49, v37, 4, v49', f'v_add_u32 v49, {CB}, v49 // LDS read',
          'v_mul_lo_u32 v50, v36, s[sgprStrideD1J]', 'v_lshlrev_b32 v50, 1, v50', 'v_lshl_add_u32 v50, v37, 4, v50 // global']
else:
    # M offset of lane row r: (r & 1) * 16 (which block) + (r >> 1) * 8; + wave * 32
    H += ['v_and_b32 v39, 1, v37', 'v_lshlrev_b32 v39, 4, v39', 'v_lshrrev_b32 v37, 1, v37', 'v_lshl_add_u32 v39, v37, 3, v39',
          'v_lshl_add_u32 v39, v38, 5, v39 // M within the tile', 'v_mul_lo_u32 v48, v36, s[sgprStrideD1J]', 'v_add_u32 v48, v48, v39',
          'v_lshlrev_b32 v48, 1, v48 // global byte offset']


def conv(a):
    o = [f'v_accvgpr_read_b32 v{20 + a + r}, acc{a + r}' for r in range(4)]
    o += [f'v_pk_mul_f32 v[{20 + a + r}:{21 + a + r}], s[sgprAlpha:sgprAlpha+1], v[{20 + a + r}:{21 + a + r}] op_sel_hi:[0,1,1]' for r in (0, 2)]
    o += [f'v_pk_add_f32 v[{20 + a + r}:{21 + a + r}], 0, v[{20 + a + r}:{21 + a + r}] // + bias (0.0)' for r in (0, 2)]
    o += [f'v_cvt_pk_bf16_f32 v{40 + a // 2 + k}, v{20 + a + 2 * k}, v{21 + a + 2 * k}' for k in (0, 1)]
    if MODE == 'lds':   # block a: mi = (a // 4) & 1 -> +32 B, ni = a // 8 -> +16 rows
        off = (32 if (a // 4) & 1 else 0) + (16 * PT if a >= 8 else 0)
        o += [f'ds_write_b64 v48, v[{40 + a // 2}:{41 + a // 2}] offset:{off}']
    return [f'/* block acc[{a}:{a + 3}] -> BF16 */'] + o


def store(ni):   # perm: blocks (mi0, mi1) of token block ni are acc[8ni], acc[8ni+4] -> v[40+4ni : 43+4ni]
    x, y = 40 + 4 * ni, 42 + 4 * ni
    if NEG and ni == 0:
        x, y = y, x
        return [f'v_permlane16_swap_b32 v{x}, v{y}', f'v_permlane16_swap_b32 v{x + 1}, v{y + 1}',
                f'buffer_store_dwordx4 v[40:43], v48, s[92:95], 0 offen nt // NEG: blocks swapped']
    return [f'v_permlane16_swap_b32 v{x}, v{y}', f'v_permlane16_swap_b32 v{x + 1}, v{y + 1}',
            f'buffer_store_dwordx4 v[{x}:{x + 3}], v48, s[92:95], {"s89" if ni else "0"} offen nt']


T = body[:k1[0]]
T += [body[k1[0]], body[k1[1]], body[k1[2]], 's_nop 7'] + conv(0) + [body[k1[3]], 's_nop 7'] + conv(8) + ['s_nop 15'] + conv(4)
if MODE == 'perm':
    T += store(0)
T += ['s_nop 15', 's_nop 4'] + conv(12)
if MODE == 'perm':
    T += store(1)
else:
    T += ['s_waitcnt lgkmcnt(0)', 's_barrier // whole C tile in LDS', 'ds_read_b128 v[24:27], v49 offset:0', f'ds_read_b128 v[28:31], v49 offset:{16 * PT}',
          's_waitcnt lgkmcnt(0)', 'buffer_store_dwordx4 v[24:27], v50, s[92:95], 0 offen nt', 'buffer_store_dwordx4 v[28:31], v50, s[92:95], s89 offen nt']
T += ['s_endpgm']
if NEG and MODE == 'lds':
    T = [l.replace('ds_write_b64 v48, v[40:41] offset:0', 'ds_write_b64 v48, v[40:41] offset:32 // NEG')
          .replace('ds_write_b64 v48, v[42:43] offset:32', 'ds_write_b64 v48, v[42:43] offset:0 // NEG') for l in T]
out = L[:last + 1] + H + T + L[endp + 1:]
open(dst, 'w').write('\n'.join(out))
print(f'{dst}: tail {MODE}{" NEG" if NEG else ""}')
