#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Last-arrival StreamK reduction for develop per-tile StreamK kernels (asm prototype).

usage: patch_lastarrival.py SRC.s DST.s
Base: develop e20e1a01 MT128x64x128 4-wave StreamK kernel (kernels/d128.s and ring variants).

Generated flow (per-tile mapping, F = skGrid/skTiles WGs per tile): the WG that starts a tile
owns it and polls the flags of its F-1 peers one after another, reloading and adding each
partial; peers store a 32 KB partial, release, set a flag and exit. The owner's critical path is
the serial chain flag(peer1) -> reload -> flag(peer2) -> reload.

This patch replaces that for F == 3 (guarded at run time; otherwise the stock path runs):
  every split WG stores its partial into its slot (same layout as the generator), waits for
  the stores, and wave 0 does one atomic add on a per-tile counter (the flag word of the tile's
  first slot). The WG that observes count F-1 is the last arrival: it resets the counter,
  reloads all F partials in parallel (96 VGPRs, v120..v215, unused by this kernel) and sums
  them in slot order ((p0 + p1) + p2), i.e. the owner's order, so the result is deterministic
  and bitwise equal to the stock kernel. It then continues to the normal store path.
  The other WGs exit. No WG ever waits on another.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
mode = sys.argv[3] if len(sys.argv) > 3 else 'store-first'
l2 = '-l2' in mode
spec = '-spec' in mode
mode = mode.replace('-l2', '').replace('-spec', '')
lean = mode.endswith('-lean')
mode = mode.removesuffix('-lean')
t = open(src).read()
key = 's_cmp_eq_u32 s[sgprStreamKLocalStart], 0           // does wg start tile?'
pos = t.rindex(key)
assert t.index('label_SK_Store:') > pos
lds = int(__import__('re').search(r'\.amdhsa_group_segment_fixed_size (\d+)', t).group(1))
ldsx = 65536 - 16  # broadcast slot (epilogue uses low LDS only)

def srd_slot(sreg):  # s[sgprSrdWS:+3] = AddressWS + slot*0x8000 ; slot in sreg
    return [f's_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]',
            's_mov_b32 s[sgprSrdWS+2], BufferOOB', 's_mov_b32 s[sgprSrdWS+3], Srd127_96',
            f's_mul_i32 s78, 0x8000, {sreg}', f's_mul_hi_u32 s79, 0x8000, {sreg}',
            's_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s78', 's_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s79']


def arrive_first():
    """Arrive-first variant: count arrival before storing the partial. Counter word (flag word of
    the tile's first slot): +1 on arrival, +16 once the partial is stored. The third arrival skips
    its own partial store, waits until (counter >> 4) == 2, reloads the two other partials and sums
    in slot order using its registers for its own slot."""
    c = ['/* ===== last-arrival StreamK reduction, arrive-first (t512 asm prototype) ===== */',
         's_mul_i32 s76, s[sgprskTiles], 3', 's_cmp_eq_u32 s76, s[sgprskGrid]', 's_cbranch_scc0 label_LA_Orig',
         's_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29', 's_cbranch_scc0 label_LA_Orig',
         's_cmp_eq_u32 s[sgprStreamKLocalStart], 0', 's_cselect_b32 s76, 1, 0',
         's_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]', 's_cselect_b32 s77, 1, 0',
         's_and_b32 s76, s76, s77', 's_cmp_eq_u32 s76, 1', 's_cbranch_scc1 label_SK_Store',
         's_mul_hi_u32 s76, s[sgprPersistentWorkGroupIndex], 0xaaaaaaab', 's_lshr_b32 s76, s76, 1',
         's_mul_i32 s76, s76, 3                              // tile base slot', 's_lshl_b32 s77, s76, 2',
         's_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]', 's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
         'v_lshlrev_b32 v119, 4, v[vgprSerial]',
         'v_readfirstlane_b32 s78, v[vgprSerial]', 's_cmp_eq_u32 s78, 0', 's_cbranch_scc0 label_LA_Bcast',
         'v_mov_b32 v118, 1', 'v_mov_b32 v117, 0', 's_mov_b64 s[78:79], exec', 's_mov_b64 exec, 1',
         'buffer_atomic_add v118, v117, s[92:95], s77 offen offset:0 sc0   // arrive',
         's_waitcnt vmcnt(0)', f'v_mov_b32 v117, {ldsx}', 'ds_write_b32 v117, v118', 's_mov_b64 exec, s[78:79]',
         'label_LA_Bcast:', 's_waitcnt lgkmcnt(0)', 's_barrier',
         f'v_mov_b32 v117, {ldsx}', 'ds_read_b32 v118, v117', 's_waitcnt lgkmcnt(0)', 'v_readfirstlane_b32 s78, v118',
         's_and_b32 s78, s78, 15', 's_cmp_ge_u32 s78, 2', 's_cbranch_scc1 label_LA_Last',
         '/* not last: store partial, release, mark ready (+16) and exit */']
    c += srd_slot('s[sgprPersistentWorkGroupIndex]')
    c += [f'v_accvgpr_read_b32 v{120 + i}, acc{i}' for i in range(32)] + ['s_nop 1', 's_mov_b32 s75, 0']
    for j in range(8):
        c += [f'buffer_store_dwordx4 v[{120 + 4 * j}:{123 + 4 * j}], v119, s[sgprSrdWS:sgprSrdWS+3], s75 offen offset:0 sc0 sc1',
              's_add_u32 s75, s75, 4096']
    c += ['s_waitcnt vmcnt(0)', 's_barrier', 'v_readfirstlane_b32 s78, v[vgprSerial]', 's_cmp_eq_u32 s78, 0',
          's_cbranch_scc0 label_GW_End_1', 'v_mov_b32 v118, 16', 'v_mov_b32 v117, 0', 's_mov_b64 exec, 1',
          'buffer_atomic_add v118, v117, s[92:95], s77 offen offset:0   // ready (no return)',
          's_waitcnt vmcnt(0)', 's_mov_b64 exec, -1', 's_branch label_GW_End_1',
          'label_LA_Last:',
          '/* last: wave 0 waits until both peers are ready, then everyone reloads */',
          'v_readfirstlane_b32 s78, v[vgprSerial]', 's_cmp_eq_u32 s78, 0', 's_cbranch_scc0 label_LA_Wait2',
          's_mov_b64 s[78:79], exec', 's_mov_b64 exec, 1', 'v_mov_b32 v117, 0',
          'label_LA_Poll:',
          'buffer_load_dword v118, v117, s[92:95], s77 offen offset:0 sc0 sc1',
          's_waitcnt vmcnt(0)', 'v_readfirstlane_b32 s75, v118', 's_lshr_b32 s75, s75, 4', 's_cmp_lt_u32 s75, 2',
          's_cbranch_scc1 label_LA_Poll',
          'v_mov_b32 v118, 0', 'buffer_store_dword v118, v117, s[92:95], s77 offen offset:0 sc0 sc1   // reset counter',
          's_mov_b64 exec, s[78:79]',
          'label_LA_Wait2:', 's_barrier',
          's_sub_u32 s74, s[sgprPersistentWorkGroupIndex], s76   // own position in tile (0..2)']
    # other slots in increasing order: o1 = (s==0 ? 1 : 0), o2 = (s==2 ? 1 : 2)
    c += ['s_cmp_eq_u32 s74, 0', 's_cselect_b32 s80, 1, 0', 's_cmp_eq_u32 s74, 2', 's_cselect_b32 s81, 1, 2']
    for bank, reg in ((152, 's80'), (184, 's81')):
        c += [f's_add_u32 s75, s76, {reg}'] + srd_slot('s75') + ['s_mov_b32 s75, 0']
        for j in range(8):
            b = bank + 4 * j
            c += [f'buffer_load_dwordx4 v[{b}:{b + 3}], v119, s[sgprSrdWS:sgprSrdWS+3], s75 offen offset:0 sc0 sc1',
                  's_add_u32 s75, s75, 4096']
    c += [f'v_accvgpr_read_b32 v{120 + i}, acc{i}' for i in range(32)]
    c += ['s_waitcnt vmcnt(0)', 's_cmp_eq_u32 s74, 2', 's_cbranch_scc1 label_LA_Own2']
    c += [f'v_add_f32 v{120 + i}, v{120 + i}, v{152 + i}' for i in range(32)]   # own(+)p_o1 ; s0: a0+p1, s1: p0+a1
    c += [f'v_add_f32 v{120 + i}, v{120 + i}, v{184 + i}' for i in range(32)]   # + p_o2
    c += ['s_branch label_LA_Sum', 'label_LA_Own2:']
    c += [f'v_add_f32 v{152 + i}, v{152 + i}, v{184 + i}' for i in range(32)]   # p0 + p1
    c += [f'v_add_f32 v{120 + i}, v{152 + i}, v{120 + i}' for i in range(32)]   # + a2
    c += ['label_LA_Sum:'] + [f'v_accvgpr_write_b32 acc{i}, v{120 + i}' for i in range(32)]
    c += ['s_nop 2', 's_branch label_SK_Store', 'label_LA_Orig:']
    return c

def early_blocks():
    """'early' mode: the store-first protocol right after the main loop (before the epilogue
    setup), the last arrival issues its 3 partial reloads there and continues through the
    stock epilogue setup while they are in flight; the sum happens at the stock fixup decision
    point. v116 = 1 marks the last arrival (VGPRs >= 114 are unused by this kernel)."""
    e = ['/* ===== early last-arrival StreamK reduction (t512 asm prototype) ===== */',
         'v_mov_b32 v116, 0',
         's_mul_i32 s76, s[sgprskTiles], 3', 's_cmp_eq_u32 s76, s[sgprskGrid]', 's_cbranch_scc0 label_LAE_Skip',
         's_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29', 's_cbranch_scc0 label_LAE_Skip',
         's_cmp_eq_u32 s[sgprStreamKLocalStart], 0', 's_cselect_b32 s76, 1, 0',
         's_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]', 's_cselect_b32 s77, 1, 0',
         's_and_b32 s76, s76, s77', 's_cmp_eq_u32 s76, 1', 's_cbranch_scc1 label_LAE_Skip',
         's_nop 15', 's_nop 15                                           // MFMA -> acc read']
    if spec:
        # Speculative check: if both peers already arrived (counter == 2) this WG is the last one
        # without storing its partial or touching the counter: reload the two peers directly.
        e += ['s_mul_hi_u32 s76, s[sgprPersistentWorkGroupIndex], 0xaaaaaaab', 's_lshr_b32 s76, s76, 1', 's_mul_i32 s76, s76, 3',
              's_lshl_b32 s77, s76, 2',
              's_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]', 's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
              'v_readfirstlane_b32 s78, v[vgprSerial]', 's_cmp_eq_u32 s78, 0', 's_cbranch_scc0 label_LAS_Bcast',
              'v_mov_b32 v117, 0', 's_mov_b64 s[78:79], exec', 's_mov_b64 exec, 1',
              'buffer_load_dword v118, v117, s[92:95], s77 offen offset:0 sc0 sc1   // peek counter', 's_waitcnt vmcnt(0)',
              f'v_mov_b32 v117, {ldsx - 4}', 'ds_write_b32 v117, v118', 's_mov_b64 exec, s[78:79]',
              'label_LAS_Bcast:', 's_waitcnt lgkmcnt(0)', 's_barrier',
              f'v_mov_b32 v117, {ldsx - 4}', 'ds_read_b32 v118, v117', 's_waitcnt lgkmcnt(0)', 'v_readfirstlane_b32 s78, v118',
              's_cmp_eq_u32 s78, 2', 's_cbranch_scc0 label_LAS_Slow',
              'v_readfirstlane_b32 s79, v[vgprSerial]', 's_cmp_eq_u32 s79, 0', 's_cbranch_scc0 label_LAS_NoReset',
              'v_mov_b32 v118, 0', 'v_mov_b32 v117, 0', 's_mov_b64 s[78:79], exec', 's_mov_b64 exec, 1',
              'buffer_store_dword v118, v117, s[92:95], s77 offen offset:0 sc0 sc1   // reset counter', 's_mov_b64 exec, s[78:79]',
              'label_LAS_NoReset:', 'v_lshlrev_b32 v119, 4, v[vgprSerial]',
              's_sub_u32 s74, s[sgprPersistentWorkGroupIndex], s76',
              's_cmp_eq_u32 s74, 0', 's_cselect_b32 s80, 1, 0', 's_cmp_eq_u32 s74, 2', 's_cselect_b32 s81, 1, 2']
        for bank, reg in ((152, 's80'), (184, 's81')):
            e += [f's_add_u32 s75, s76, {reg}'] + srd_slot('s75') + ['s_mov_b32 s77, 0']
            for j in range(8):
                b = bank + 4 * j
                e += [f'buffer_load_dwordx4 v[{b}:{b + 3}], v119, s[sgprSrdWS:sgprSrdWS+3], s77 offen offset:0 sc0 sc1',
                      's_add_u32 s77, s77, 4096']
        e += [f'v_accvgpr_read_b32 v{120 + i}, acc{i}' for i in range(32)]
        e += ['v_mov_b32 v116, 2', 'v_cmp_eq_u32 vcc, 2, v116', 's_cmp_eq_u32 s74, 2', 's_cselect_b32 s79, 3, 2',
              'v_mov_b32 v116, s79                     // 2: own slot < 2, 3: own slot == 2',
              's_branch label_LAE_Skip', 'label_LAS_Slow:']
    e += srd_slot('s[sgprPersistentWorkGroupIndex]')
    e += [f'v_accvgpr_read_b32 v{120 + i}, acc{i}' for i in range(32)]
    e += ['s_nop 1', 'v_lshlrev_b32 v119, 4, v[vgprSerial]', 's_mov_b32 s77, 0']
    for j in range(8):
        e += [f'buffer_store_dwordx4 v[{120 + 4 * j}:{123 + 4 * j}], v119, s[sgprSrdWS:sgprSrdWS+3], s77 offen offset:0 sc0 sc1',
              's_add_u32 s77, s77, 4096']
    e += ['s_waitcnt vmcnt(0)', 's_barrier',
          's_mul_hi_u32 s76, s[sgprPersistentWorkGroupIndex], 0xaaaaaaab', 's_lshr_b32 s76, s76, 1', 's_mul_i32 s76, s76, 3',
          's_lshl_b32 s77, s76, 2',
          's_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]', 's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
          'v_readfirstlane_b32 s78, v[vgprSerial]', 's_cmp_eq_u32 s78, 0', 's_cbranch_scc0 label_LAE_Bcast',
          'v_mov_b32 v118, 1', 'v_mov_b32 v117, 0', 's_mov_b64 s[78:79], exec', 's_mov_b64 exec, 1',
          'buffer_atomic_add v118, v117, s[92:95], s77 offen offset:0 sc0', 's_waitcnt vmcnt(0)',
          f'v_mov_b32 v117, {ldsx}', 'ds_write_b32 v117, v118', 's_mov_b64 exec, s[78:79]',
          'label_LAE_Bcast:', 's_waitcnt lgkmcnt(0)', 's_barrier',
          f'v_mov_b32 v117, {ldsx}', 'ds_read_b32 v118, v117', 's_waitcnt lgkmcnt(0)', 'v_readfirstlane_b32 s78, v118',
          's_cmp_lt_u32 s78, 2', 's_cbranch_scc1 label_GW_End_1',
          'v_readfirstlane_b32 s79, v[vgprSerial]', 's_cmp_eq_u32 s79, 0', 's_cbranch_scc0 label_LAE_NoReset',
          'v_mov_b32 v118, 0', 'v_mov_b32 v117, 0', 's_mov_b64 s[78:79], exec', 's_mov_b64 exec, 1',
          'buffer_store_dword v118, v117, s[92:95], s77 offen offset:0 sc0 sc1', 's_mov_b64 exec, s[78:79]',
          'label_LAE_NoReset:']
    for q in range(3):
        e += [f's_add_u32 s75, s76, {q}'] + srd_slot('s75') + ['s_mov_b32 s77, 0']
        for j in range(8):
            b = 120 + 32 * q + 4 * j
            e += [f'buffer_load_dwordx4 v[{b}:{b + 3}], v119, s[sgprSrdWS:sgprSrdWS+3], s77 offen offset:0 sc0 sc1',
                  's_add_u32 s77, s77, 4096']
    e += ['v_mov_b32 v116, 1', 'label_LAE_Skip:']
    if l2:  # partials stay in the tile group's XCD L2 (WGMXCC grouping puts the 3 WGs on one XCD)
        e = [x.replace(' offen offset:0 sc0 sc1', ' offen offset:0') if 'SrdWS' in x else x for x in e]
    late = ['/* early last-arrival: sum at the stock decision point */',
            'v_readfirstlane_b32 s76, v116', 's_cmp_eq_u32 s76, 0', 's_cbranch_scc1 label_LAE_Stock', 's_waitcnt vmcnt(0)',
            's_cmp_eq_u32 s76, 3', 's_cbranch_scc1 label_LAE_Own2']
    late += [f'v_add_f32 v{120 + i}, v{120 + i}, v{152 + i}' for i in range(32)]   # p0+p1 | own+p_o1
    late += [f'v_add_f32 v{120 + i}, v{120 + i}, v{184 + i}' for i in range(32)]   # + p2 | + p_o2
    late += ['s_branch label_LAE_Summed', 'label_LAE_Own2:']
    late += [f'v_add_f32 v{152 + i}, v{152 + i}, v{184 + i}' for i in range(32)]   # p0 + p1
    late += [f'v_add_f32 v{120 + i}, v{152 + i}, v{120 + i}' for i in range(32)]   # + a2
    late += ['label_LAE_Summed:']
    if lean:
        late += lean_store()
    late += [f'v_accvgpr_write_b32 acc{i}, v{120 + i}' for i in range(32)]
    late += ['s_nop 2', 's_branch label_SK_Store', 'label_LAE_Stock:']
    return e, late


def lean_store():
    """Lean epilogue for the last arrival (v120..v151 = summed accumulators): D = bf16(acc*alpha
    [*1.0 + 0.0]) stored as one dwordx2 per lane per 16x16 MFMA tile. MFMA 16x16 output layout:
    lane l holds rows 4*(l/16)..+3 (descriptor m, contiguous in D) of column l%16 (n). Tile C[i,j]
    = acc[4i+16j..+3], m = WG0*128 + (w%2)*64 + 16i, n = WG1*64 + (w/2)*32 + 16j. Guarded:
    beta == 0, no activation, null bias and scale-alpha vector (num_records 0), no edge tiles;
    otherwise the stock store path runs. '+ 0.0' keeps the stock signed-zero behaviour."""
    c = ['/* lean last-arrival store (t512 asm prototype) */',
         's_cmp_eq_u32 s[sgprBeta], 0', 's_cbranch_scc0 label_LAL_Stock',
         's_cmp_eq_u32 s[sgprActivationType], 0', 's_cbranch_scc0 label_LAL_Stock',
         's_cmp_eq_u32 s94, 0                                 // scale-alpha vector num_records', 's_cbranch_scc0 label_LAL_Stock',
         's_cmp_eq_u32 s98, 0                                 // bias num_records', 's_cbranch_scc0 label_LAL_Stock',
         's_and_b32 s76, s[sgprSizesFree+0], 127', 's_cmp_eq_u32 s76, 0', 's_cbranch_scc0 label_LAL_Stock',
         's_and_b32 s76, s[sgprSizesFree+1], 63', 's_cmp_eq_u32 s76, 0', 's_cbranch_scc0 label_LAL_Stock',
         'v_and_b32 v117, 63, v[vgprSerial]', 'v_lshrrev_b32 v118, 6, v[vgprSerial]',
         'v_and_b32 v115, 1, v118', 'v_lshrrev_b32 v118, 1, v118',
         'v_lshrrev_b32 v114, 4, v117', 'v_lshlrev_b32 v114, 2, v114', 'v_lshlrev_b32 v115, 6, v115', 'v_add_u32 v114, v114, v115',
         's_mul_i32 s76, s[sgprWorkGroup0], 128', 'v_add_u32 v114, s76, v114                  // m',
         'v_and_b32 v117, 15, v117', 'v_lshlrev_b32 v118, 5, v118', 'v_add_u32 v117, v117, v118',
         's_mul_i32 s76, s[sgprWorkGroup1], 64', 'v_add_u32 v117, s76, v117                  // n',
         'v_mul_lo_u32 v117, v117, s[sgprStridesD]', 'v_add_u32 v117, v117, v114', 'v_lshlrev_b32 v117, 1, v117',
         's_mov_b64 s[92:93], s[sgprAddressD:sgprAddressD+1]', 's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
         's_lshl_b32 s77, s[sgprStridesD], 5                  // 16 columns * 2 bytes']
    for j in range(2):
        for i in range(4):
            k = 120 + 4 * i + 16 * j
            c += [f'v_pk_mul_f32 v[{k}:{k + 1}], s[sgprAlpha:sgprAlpha+1], v[{k}:{k + 1}] op_sel_hi:[0,1,1]',
                  f'v_pk_mul_f32 v[{k + 2}:{k + 3}], s[sgprAlpha:sgprAlpha+1], v[{k + 2}:{k + 3}] op_sel_hi:[0,1,1]']
            c += [f'v_add_f32 v{k + r}, 0, v{k + r}' for r in range(4)]
            c += [f'v_cvt_pk_bf16_f32 v216, v{k}, v{k + 1}', f'v_cvt_pk_bf16_f32 v217, v{k + 2}, v{k + 3}',
                  f'buffer_store_dwordx2 v[216:217], v117, s[92:95], {"s77" if j else "0"} offen offset:{32 * i}']
    c += ['s_branch label_GW_End_1', 'label_LAL_Stock:']
    return c

c = ['/* ===== last-arrival StreamK reduction (t512 asm prototype) ===== */',
     's_mul_i32 s76, s[sgprskTiles], 3',
     's_cmp_eq_u32 s76, s[sgprskGrid]                    // F == 3 ?',
     's_cbranch_scc0 label_LA_Orig',
     's_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29   // per-tile mapping?',
     's_cbranch_scc0 label_LA_Orig',
     's_cmp_eq_u32 s[sgprStreamKLocalStart], 0',
     's_cselect_b32 s76, 1, 0',
     's_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]',
     's_cselect_b32 s77, 1, 0',
     's_and_b32 s76, s76, s77',
     's_cmp_eq_u32 s76, 1                                // whole tile: plain store',
     's_cbranch_scc1 label_SK_Store',
     '/* store own partial (generator layout: slot*32K + j*4K + serial*16) */']
c += srd_slot('s[sgprPersistentWorkGroupIndex]')
c += [f'v_accvgpr_read_b32 v{120 + i}, acc{i}' for i in range(32)]
c += ['s_nop 1', 'v_lshlrev_b32 v119, 4, v[vgprSerial]', 's_mov_b32 s77, 0']
for j in range(8):
    c += [f'buffer_store_dwordx4 v[{120 + 4 * j}:{123 + 4 * j}], v119, s[sgprSrdWS:sgprSrdWS+3], s77 offen offset:0 sc0 sc1',
          's_add_u32 s77, s77, 4096']
c += ['s_waitcnt vmcnt(0)                                 // release partial',
      's_barrier',
      # tile base slot = idx - idx % 3 ; idx/3 via magic 0xAAAAAAAB >> 1
      's_mul_hi_u32 s76, s[sgprPersistentWorkGroupIndex], 0xaaaaaaab',
      's_lshr_b32 s76, s76, 1',
      's_mul_i32 s76, s76, 3                              // s76 = tile base slot',
      's_lshl_b32 s77, s76, 2                             // counter byte offset',
      's_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]',
      's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
      'v_readfirstlane_b32 s78, v[vgprSerial]',
      's_cmp_eq_u32 s78, 0', 's_cbranch_scc0 label_LA_Bcast',
      'v_mov_b32 v118, 1', 'v_mov_b32 v117, 0',
      's_mov_b64 s[78:79], exec', 's_mov_b64 exec, 1',
      'buffer_atomic_add v118, v117, s[92:95], s77 offen offset:0 sc0   // old = counter++ (returns pre-op)',
      's_waitcnt vmcnt(0)',
      f'v_mov_b32 v117, {ldsx}',
      'ds_write_b32 v117, v118',
      's_mov_b64 exec, s[78:79]',
      'label_LA_Bcast:',
      's_waitcnt lgkmcnt(0)', 's_barrier',
      f'v_mov_b32 v117, {ldsx}', 'ds_read_b32 v118, v117', 's_waitcnt lgkmcnt(0)',
      'v_readfirstlane_b32 s78, v118',
      's_cmp_lt_u32 s78, 2                                // not last arrival -> exit',
      's_cbranch_scc1 label_GW_End_1',
      '/* last arrival: reset counter, reload the 3 partials in parallel, sum in slot order */',
      'v_readfirstlane_b32 s79, v[vgprSerial]', 's_cmp_eq_u32 s79, 0', 's_cbranch_scc0 label_LA_NoReset',
      'v_mov_b32 v118, 0', 'v_mov_b32 v117, 0', 's_mov_b64 s[78:79], exec', 's_mov_b64 exec, 1',
      'buffer_store_dword v118, v117, s[92:95], s77 offen offset:0 sc0 sc1   // reset counter',
      's_mov_b64 exec, s[78:79]',
      'label_LA_NoReset:']
for p in range(3):
    c += [f's_add_u32 s75, s76, {p}'] + srd_slot('s75') + ['s_mov_b32 s77, 0']
    for j in range(8):
        b = 120 + 32 * p + 4 * j
        c += [f'buffer_load_dwordx4 v[{b}:{b + 3}], v119, s[sgprSrdWS:sgprSrdWS+3], s77 offen offset:0 sc0 sc1',
              's_add_u32 s77, s77, 4096']
c += ['s_waitcnt vmcnt(0)']
c += [f'v_add_f32 v{120 + i}, v{120 + i}, v{152 + i}' for i in range(32)]
c += [f'v_add_f32 v{120 + i}, v{120 + i}, v{184 + i}' for i in range(32)]
c += [f'v_accvgpr_write_b32 acc{i}, v{120 + i}' for i in range(32)]
c += ['s_nop 2', 's_branch label_SK_Store', 'label_LA_Orig:']
if mode == 'arrive':
    c = arrive_first()
if mode == 'early':
    e, late = early_blocks()
    t = t[:pos] + '\n'.join(late) + '\n' + t[pos:]
    q = t.index('/* Check if custom structure pointer is null */', t.index('label_Summation_End_'))
    assert q < pos
    t = t[:q] + '\n'.join(e) + '\n' + t[q:]
else:
    t = t[:pos] + '\n'.join(c) + '\n' + t[pos:]
open(dst, 'w').write(t)
print(dst, 'last-arrival', mode, 'inserted; LDS', lds)
