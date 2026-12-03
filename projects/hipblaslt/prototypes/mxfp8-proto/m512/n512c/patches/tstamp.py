#!/usr/bin/env python3
"""tstamp.py IN.s OUT.s {ours|fly} : diagnostic per-wave timeline records (wrong output; s4096b tstamp_asm.py method).

Every wave reads s_memrealtime (100 MHz global clock) at kernel entry; after its last output store it waits vmcnt(0),
reads s_memrealtime, HW_ID and XCC_ID, and lane 0 writes 8 dwords {start lo, start hi, end lo, end hi, hw_id, xcc_id,
p0, p1} at its tile's first token row, weight columns 16w..16w+15 (bytes 32w..32w+31 of the tile origin; no other wave
writes there after its own store). Output layout: PyTorch Y[512,1152] BF16, tile = 48 tokens x 64 weights for both kernels.
ours (emit512 EPI=1 kernels): p0 / p1 = low dwords of s_memrealtime just before the first / after the last MFMA.
fly (FlyDSL final ISA, D SRD s[0:3] based at the tile origin at the end): p0 = p1 = 0.
"""
import re, sys
src, dst, kind = sys.argv[1:4]
s = open(src).read()
REC = ['s_waitcnt vmcnt(0)  // tstamp: output stores done', 's_memrealtime s[88:89]',
       's_getreg_b32 s90, hwreg(HW_REG_HW_ID)', 's_getreg_b32 s91, hwreg(HW_REG_XCC_ID)', 's_waitcnt lgkmcnt(0)']
if kind == 'ours':
    i = s.index('label_common_kernel_entry:')
    j = s.index('\n', i)
    s = s[:j + 1] + 's_memrealtime s[100:101]  // tstamp start\n' + s[j + 1:]
    i = s.index('/* n512c lean store: addresses under the last MFMAs */')   # follows the last MFMA
    s = s[:i] + 's_memrealtime s[98:99]  // tstamp last MFMA\n' + s[i:]
    i = s.index('v_mfma_scale_f32_16x16x128_f8f6f4', s.index('/* PRELOOP start */'))
    s = s[:i] + 's_memrealtime s[96:97]  // tstamp first MFMA\n' + s[i:]
    i = s.index('label_N512_Lean:'); k = s.index('s_endpgm', i)
    rec = REC + ['v_mov_b32 v52, s100', 'v_mov_b32 v53, s101', 'v_mov_b32 v54, s88', 'v_mov_b32 v55, s89',
                 'v_mov_b32 v56, s90', 'v_mov_b32 v57, s91', 'v_mov_b32 v58, s96', 'v_mov_b32 v59, s98',
                 'v_readfirstlane_b32 s92, v0', 's_lshr_b32 s92, s92, 6', 's_lshl_b32 s92, s92, 5',   # 32 * wave
                 's_mul_i32 s93, s3, 48', 's_mul_i32 s93, s93, s42', 's_lshl_b32 s94, s2, 6', 's_add_u32 s93, s93, s94',
                 's_lshl_b32 s93, s93, 1', 's_add_u32 s93, s93, s92', 'v_mov_b32 v60, s93',
                 's_mov_b64 exec, 1', 'buffer_store_dwordx4 v[52:55], v60, s[72:75], 0 offen offset:0',
                 'buffer_store_dwordx4 v[56:59], v60, s[72:75], 0 offen offset:16', 's_waitcnt vmcnt(0)', 's_endpgm']
    s = s[:k] + '\n'.join(rec) + '\n// tstamp end' + s[k + len('s_endpgm'):]
    s = re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 102', s)
    s = re.sub(r'(\.sgpr_count:\s+)\d+', r'\g<1>102', s)
else:
    lab = re.search(r'^(bmm_a8w8_mxscale\w+):\n', s, re.M)
    s = s.replace(lab.group(0), lab.group(0) + '\ts_memrealtime s[96:97] // tstamp start\n\tv_readfirstlane_b32 s98, v0\n\ts_lshr_b32 s98, s98, 6\n\ts_lshl_b32 s98, s98, 5\n', 1)
    k = s.rindex('s_endpgm', 0, s.index('.Lfunc_end'))
    rec = ['s_mov_b64 exec, -1'] + REC + ['v_mov_b32 v0, s96', 'v_mov_b32 v1, s97', 'v_mov_b32 v2, s88', 'v_mov_b32 v3, s89',
                                          'v_mov_b32 v4, s90', 'v_mov_b32 v5, s91', 'v_mov_b32 v6, 0', 'v_mov_b32 v7, 0',
                                          'v_mov_b32 v8, s98', 's_mov_b64 exec, 1',
                                          'buffer_store_dwordx4 v[0:3], v8, s[0:3], 0 offen', 'buffer_store_dwordx4 v[4:7], v8, s[0:3], 0 offen offset:16',
                                          's_waitcnt vmcnt(0)', 's_endpgm']
    s = s[:k] + '\n\t'.join(rec) + '\n.LBB_tsx:  // tstamp: early exit of the padding workgroups (no D SRD), no record\n\ts_endpgm' + s[k + len('s_endpgm'):]
    m = re.search(r's_cbranch_scc1 (\.LBB0_\d+)\n', s)    # first branch: workgroups beyond the tile count exit
    assert s.count(m.group(1) + ':') == 1 and m.start() < s.index('s_load_dwordx8')
    s = s[:m.start()] + 's_cbranch_scc1 .LBB_tsx\n' + s[m.end():]
    s = re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 102', s)
open(dst, 'w').write(s)
print(dst)
