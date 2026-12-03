#!/usr/bin/env python3
"""Per-wave timestamp instrumentation (diagnostic only; output Y is corrupted where records land).

Usage: instrument.py {hip,fly} IN.s OUT.s
Each wave records 8 dwords [pid | wave<<16, HW_ID, XCC_ID, start (s_memrealtime lo, 100 MHz), end lo, end hi,
tile, 0x5a5a5a5a] into its own output bytes: Y + tile*256 + wave*64 (column n=0 of the rows the wave owns),
after s_waitcnt vmcnt(0) and a workgroup barrier so the workgroup's own D stores are complete.
hip: s25600 lean fast path (start at label_common_kernel_entry, raw WG id s13; end before the lean s_endpgm;
     tile = s[sgprWorkGroup0], Y = s[sgprAddressD]). Uses s100/s101 (+ s88-s91, s96-s99 at the end).
fly: FlyDSL bmm t32x128x256 (start at entry, WG id s8, Y from kernarg 0; tile = pid/8 + (pid%8)*25).
     Uses s96-s101 (next_free_sgpr 96 -> 102) and v220-v229 (next_free_vgpr/accum_offset 220 -> 232).
"""
import re, sys
mode, src, dst = sys.argv[1:4]
L = open(src).read().split('\n')


def end_block(tile_code, y_lo, y_hi, a, b):  # a, b: temp SGPRs; VB..VB+9 dead VGPRs
    v = VB
    return (['/* instrument: end record */', 's_waitcnt vmcnt(0)', 's_barrier',
             f's_getreg_b32 s{a}, hwreg(HW_REG_HW_ID)', f'v_mov_b32 v{v + 1}, s{a}',
             f's_getreg_b32 s{a}, hwreg(HW_REG_XCC_ID)', f'v_mov_b32 v{v + 2}, s{a}',
             f'v_mov_b32 v{v}, s{PIDW}', f'v_mov_b32 v{v + 3}, s{START}', f'v_mov_b32 v{v + 7}, 0x5a5a5a5a'] + tile_code(a, b) +
            [f'v_mov_b32 v{v + 6}, s{b} // tile', f's_lshl_b32 s{b}, s{b}, 8', f's_lshr_b32 s{a}, s{PIDW}, 16',
             f's_lshl_b32 s{a}, s{a}, 6', f's_add_u32 s{b}, s{b}, s{a} // tile*256 + wave*64',
             f's_add_u32 s{a}, {y_lo}, s{b}', f's_addc_u32 s{b}, {y_hi}, 0', f'v_mov_b32 v{v + 8}, s{a}', f'v_mov_b32 v{v + 9}, s{b}',
             f's_memrealtime s[{a}:{b}]', 's_waitcnt lgkmcnt(0)', f'v_mov_b32 v{v + 4}, s{a}', f'v_mov_b32 v{v + 5}, s{b}',
             f's_memtime s[{a}:{b}]', 's_waitcnt lgkmcnt(0)', f'v_mov_b32 v{v + 11}, s{a} // shader clock end', f'v_mov_b32 v{v + 10}, v{MT}',
             f'v_mov_b32 v{v + 12}, 0', f'v_mov_b32 v{v + 13}, 0',
             's_mov_b64 exec, 1',
             f'global_store_dwordx4 v[{v + 8}:{v + 9}], v[{v}:{v + 3}], off', f'global_store_dwordx4 v[{v + 8}:{v + 9}], v[{v + 4}:{v + 7}], off offset:16',
             f'global_store_dwordx4 v[{v + 8}:{v + 9}], v[{v + 10}:{v + 13}], off offset:32'])


def start_block(pid_s, tmp_pair):
    a, b = tmp_pair
    return ['/* instrument: start */', f's_memtime s[{a}:{b}]', 's_waitcnt lgkmcnt(0)', f'v_mov_b32 v{MT}, s{a} // shader clock start',
            f's_memrealtime s[{a}:{b}]', 's_waitcnt lgkmcnt(0)', f's_mov_b32 s{START}, s{a}',
            f'v_readfirstlane_b32 s{a}, v0', f's_lshr_b32 s{a}, s{a}, 6', f's_lshl_b32 s{a}, s{a}, 16', f's_or_b32 s{PIDW}, {pid_s}, s{a}']


if mode == 'hip':
    START, PIDW, VB, MT = 100, 101, 60, 250
    i = next(k for k, l in enumerate(L) if l.startswith('s_mov_b32 s[sgprWorkGroup0+0], s13'))
    L[i + 1:i + 1] = start_block('s13', (98, 99))
    h = next(k for k, l in enumerate(L) if l.startswith('/* lean epilogue */'))
    e = next(k for k in range(h, len(L)) if L[k].startswith('s_endpgm'))
    L[e:e] = end_block(lambda a, b: [f's_mov_b32 s{b}, s[sgprWorkGroup0]'], 's[sgprAddressD]', 's[sgprAddressD+1]', 96, 97)
    txt = '\n'.join(L)
    txt = re.sub(r'(\.amdhsa_next_free_sgpr )\d+', r'\g<1>102', txt)
else:
    START, PIDW, VB, MT = 96, 97, 220, 234
    k0 = next(k for k, l in enumerate(L) if l.startswith('bmm_a8w8_mxscale') and l.endswith(':'))
    L[k0 + 1:k0 + 1] = start_block('s8', (100, 101)) + ['s_load_dwordx2 s[98:99], s[4:5], 0x0 // Y', 's_waitcnt lgkmcnt(0)']
    e = next(k for k, l in enumerate(L) if l.strip() == 's_endpgm')
    tile = lambda a, b: [f's_and_b32 s{b}, s{PIDW}, 0xffff // pid', f's_and_b32 s{a}, s{b}, 7', f's_mul_i32 s{a}, s{a}, 25',
                         f's_lshr_b32 s{b}, s{b}, 3', f's_add_u32 s{b}, s{b}, s{a} // tile = pid/8 + (pid%8)*25']
    L[e:e] = end_block(tile, 's98', 's99', 100, 101)
    txt = '\n'.join(L)
    txt = re.sub(r'(\.amdhsa_next_free_sgpr )\d+', r'\g<1>102', txt)
    txt = re.sub(r'(\.amdhsa_next_free_vgpr )\d+', r'\g<1>236', txt)
    txt = re.sub(r'(\.amdhsa_accum_offset )\d+', r'\g<1>236', txt)
open(dst, 'w').write(txt)
print(dst, mode, 'instrumented')
