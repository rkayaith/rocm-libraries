#!/usr/bin/env python3
"""n2048b: straight from the last K iteration to the lean store (launch-specific part of specialized-prologue).

usage: patch_direct.py SRC.s DST.s [keepalpha] [stage]
SRC: round6/n2048 chain B kernel (b-sp-x4.s: MT128x96x256, preshuffle-to-registers, load-spread, lean x4 store).
hipBLASLt M=1152 (weights, tile 128), N=2048 (tokens, tile 96, last tile 32 valid), K=5120.

All loop exits reach label_SkipToEnd, then run the tail-loop check, the post-loop SRD/batch/GSU selection, the
epilogue kernarg s_loads and the lean-store guards (the last token tile, 32 valid of 96, took the stock epilogue).
For the measured launch (K % 256 == 0, one tile per workgroup, ArgType 0, alpha 1, beta 0, no bias, scale vectors
or activation) this branches from label_SkipToEnd straight to a guard-free lean store:
  - D SRD built here: base = D + WG1*96*ldd*2, num_records = min(96, N - 96*WG1)*ldd*2, so the stores of the
    out-of-range tokens of the last token tile are dropped by the buffer range check (all offsets in the VGPR);
  - accumulators -> BF16 (alpha = 1 and the stock +0.0 dropped unless 'keepalpha'), v_permlane16_swap pairs the
    wave's two 16-row subtiles, 6 x 16-byte stores per lane (as patch_lean96 t128 x4), then s_endpgm.
Any other launch gives wrong results; the strict probe is the gate.
Accumulator layout: acc[8j+4i+r] = C[32w + 16i + 4*(l/16) + r][16j + l%16] (M rows = weights, N cols = tokens).

'stage' (FlyDSL's store_tile): instead of the lane swap, each lane writes its 12 groups of 4 consecutive M values
(8 bytes) into an LDS copy of the 96 x 128 BF16 tile (row = token, 272-byte row pitch, LDS 0..26111: the unused A
region of the generated kernel), one barrier, then each wave reads 6 x 16 bytes per lane and stores them so every
store instruction writes 4 whole 256-byte token rows (8 full 128-byte lines).
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
keepalpha = 'keepalpha' in sys.argv[3:]
stage = 'stage' in sys.argv[3:]
L = open(src).read().split('\n')
i = L.index('label_SkipToEnd:')
c = ['/* n2048b: direct lean store (launch-specific, see patch_direct.py) */',
     's_mov_b32 m0, 0x30000                        // DS clamp above every LDS address used here',
     's_nop 7', 's_nop 7']
c += [f'v_accvgpr_read_b32 v{120 + k}, acc{k}' for k in range(48)]
c += [  # D SRD
    's_mul_i32 s8, s[sgprWorkGroup1], 96', 's_sub_u32 s9, s[sgprSizesFree+1], s8   // tokens left',
    's_min_u32 s9, s9, 96', 's_mul_i32 s9, s9, s[sgprStridesD]', 's_lshl_b32 s14, s9, 1   // num_records',
    's_mul_i32 s8, s8, s[sgprStridesD]', 's_mul_hi_u32 s9, s8, 2', 's_lshl_b32 s8, s8, 1',
    's_add_u32 s12, s[sgprAddressD], s8', 's_addc_u32 s13, s[sgprAddressD+1], s9', 's_mov_b32 s15, Srd127_96']
if stage:
    P = 272  # LDS row pitch (bytes) of the staged tile
    c += [  # LDS write address: n*P + 2*(32w + 16i + 4g) (+ 16j*P, + 32i as immediates)
        'v_and_b32 v192, 63, v[vgprSerial]', 'v_and_b32 v194, 15, v192', f'v_mul_u32_u24 v194, {P}, v194',
        'v_lshrrev_b32 v193, 4, v192', 'v_lshl_add_u32 v194, v193, 3, v194',
        'v_lshrrev_b32 v195, 6, v[vgprSerial]', 'v_lshl_add_u32 v194, v195, 6, v194   // + 64*w bytes',
        # read/store: chunk id q = (k*4 + w)*64 + l, n = q/16, mc = q%16
        'v_lshlrev_b32 v195, 6, v195', 'v_add_u32 v192, v195, v192   // q for k = 0',
        'v_lshrrev_b32 v193, 4, v192', 'v_and_b32 v196, 15, v192',
        f'v_mul_u32_u24 v197, {P}, v193', 'v_lshl_add_u32 v197, v196, 4, v197   // LDS read address (k = 0)',
        'v_mul_lo_u32 v195, v193, s[sgprStridesD]', 's_lshl_b32 s8, s[sgprWorkGroup0], 7',
        'v_lshl_add_u32 v195, v196, 3, v195', 'v_add_u32 v195, s8, v195', 'v_lshlrev_b32 v195, 1, v195   // D byte offset (k = 0)',
        's_mul_i32 s9, s[sgprStridesD], 32          // 16 tokens (bytes) per k step']
    for j in range(6):
        for ii in range(2):
            k = 120 + 8 * j + 4 * ii
            p = 168 + 4 * j + 2 * ii
            c += [f'v_cvt_pk_bf16_f32 v{p}, v{k}, v{k + 1}', f'v_cvt_pk_bf16_f32 v{p + 1}, v{k + 2}, v{k + 3}']
            c += [f'ds_write_b64 v194, v[{p}:{p + 1}] offset:{16 * j * P + 32 * ii}']
    c += ['s_waitcnt lgkmcnt(0)', 's_barrier']
    for k in range(6):
        c += [f'ds_read_b128 v[{168 + 4 * k}:{171 + 4 * k}], v197 offset:{16 * k * P}']
    for k in range(6):
        c += [f's_waitcnt lgkmcnt({5 - k})']
        if k:
            c += ['v_add_u32 v195, s9, v195']
        c += [f'buffer_store_dwordx4 v[{168 + 4 * k}:{171 + 4 * k}], v195, s[12:15], 0 offen offset:0']
    c += ['s_endpgm']
    out = L[:i + 1] + c + L[i + 1:]
    open(dst, 'w').write('\n'.join(out))
    print(dst, 'direct lean store, LDS-staged full lines')
    sys.exit(0)
c += [
    # lane offsets: m = 128*WG0 + 32w + 8*(g>>1) + 16*(g&1), n = l%16 (+16j)
    'v_and_b32 v192, 63, v[vgprSerial]', 'v_lshrrev_b32 v193, 4, v192', 'v_and_b32 v196, 1, v193',
    'v_lshrrev_b32 v193, 1, v193', 'v_lshlrev_b32 v193, 3, v193', 'v_lshl_add_u32 v193, v196, 4, v193',
    's_mul_i32 s8, s[sgprWorkGroup0], 128', 'v_add_u32 v193, s8, v193',
    'v_lshrrev_b32 v195, 6, v[vgprSerial]', 'v_lshl_add_u32 v193, v195, 5, v193     // m',
    'v_and_b32 v194, 15, v192', 'v_mul_lo_u32 v195, v194, s[sgprStridesD]', 'v_add_u32 v195, v195, v193',
    'v_lshlrev_b32 v195, 1, v195                // byte offset of (m, n) relative to the token tile',
    's_mul_i32 s9, s[sgprStridesD], 32          // 16 tokens (bytes)']
for j in range(6):
    for ii in range(2):
        k = 120 + 8 * j + 4 * ii
        if keepalpha:
            c += [f'v_pk_mul_f32 v[{k}:{k + 1}], s[sgprAlpha:sgprAlpha+1], v[{k}:{k + 1}] op_sel_hi:[0,1,1]',
                  f'v_pk_mul_f32 v[{k + 2}:{k + 3}], s[sgprAlpha:sgprAlpha+1], v[{k + 2}:{k + 3}] op_sel_hi:[0,1,1]']
            c += [f'v_add_f32 v{k + r}, 0, v{k + r}' for r in range(4)]
        p = 168 + 4 * j + 2 * ii
        c += [f'v_cvt_pk_bf16_f32 v{p}, v{k}, v{k + 1}', f'v_cvt_pk_bf16_f32 v{p + 1}, v{k + 2}, v{k + 3}']
for j in range(6):
    a = 168 + 4 * j
    c += [f'v_permlane16_swap_b32 v{a}, v{a + 2}', f'v_permlane16_swap_b32 v{a + 1}, v{a + 3}']
c += ['s_nop 1']
for j in range(6):
    a = 168 + 4 * j
    if j:
        c += [f'v_add_u32 v195, s9, v195']
    c += [f'buffer_store_dwordx4 v[{a}:{a + 3}], v195, s[12:15], 0 offen offset:0']
c += ['s_endpgm']
out = L[:i + 1] + c + L[i + 1:]
open(dst, 'w').write('\n'.join(out))
print(dst, 'direct lean store', 'keepalpha' if keepalpha else 'alpha=1')
