"""Derive a four-wave port of the retained specialized path, with four 16x16 quadrants."""
from pathlib import Path
W=Path(__file__).resolve().parents[1];B=W.parent
s=(B/'m32b/patches/spec.py').read_text()
s=s.replace('STAGE = 8192 if a.compact else 18432','STAGE = 32768 if a.compact else 40960').replace('BB = 0x1000 if a.compact else 0x2000','BB = 0x4000 if a.compact else 0x2000')
s=s.replace("SA0 = 0x0", "SA0 = 0x0").replace('SB0 = SA0 + 0x800','SB0 = SA0 + 0x2000')
s=s.replace("for i, (so, off) in enumerate([(0, 0), (0, 1024), ('s19', 0), ('s19', 1024), (0, 2048), (0, 3072), ('s19', 2048), ('s19', 3072)]):", "for i, (so, off) in enumerate([(0, 0), (0, 1024), (0, 2048), (0, 3072)]):")
s=s.replace("('v7', 's19', 0, 2048), ('v8', 's19', 0, 3072), ('v7', 's19', 128, 6016), ('v8', 's19', 128, 7040)", "")
s=s.replace("e(f's_mov_b32 m0, {BB + stg + m}')", "e('s_mul_i32 s22, s99, 7168'); e(f's_add_u32 m0, s22, {BB + stg + m}')")
# Shift compact whole-split scale DTL destinations to independent 2KiB per-wave panels.
s=s.replace("e(f's_mov_b32 m0, {lds}')", "e('s_lshl_b32 s22, s99, 10'); e(f's_add_u32 m0, s22, {lds}')")
s=s.replace("e(f's_mov_b32 m0, {lds} // LDS-DMA adds the instruction offset to the LDS address too')", "e('s_lshl_b32 s22, s99, 10'); e(f's_add_u32 m0, s22, {lds} // per-wave panel')")
# Wave coordinates remain scalar, independent from the closed-form tile/split registers.
s=s.replace("e('v_and_b32 v95, 63, v0 // lane')", "e('v_and_b32 v95, 63, v0 // lane'); e('s_and_b32 s100, s99, 1 // weight-side wave'); e('s_lshr_b32 s101, s99, 1 // token-side wave')")
s=s.replace("e('s_add_u32 s80, s10, s20')", "e('s_mul_i32 s22, s100, 81920'); e('s_add_u32 s20, s20, s22'); e('s_add_u32 s80, s10, s20')")
s=s.replace("e('s_add_u32 s84, s24, s20');", "e('s_mul_i32 s22, s101, 81920'); e('s_add_u32 s20, s20, s22'); e('s_add_u32 s84, s24, s20');")
s=s.replace("e(f's_mul_i32 s21, s17, {K} // tile * scale span')", "e(f's_mul_i32 s20, s18, {NT * 256} // scale split offset'); e(f's_mul_i32 s21, s17, {K} // tile * scale span')")
s=s.replace("e(f's_mov_b32 s82, {31 * K + 256}')", "e(f's_mov_b32 s82, {16*K - NT*4096*(SPLITS-1)})')") if False else s
# A source bound covers at most the current 16-row block's remaining data; last split is limiting.
s=s.replace("e(f's_mov_b32 s82, {31 * K + 256}')", "e(f's_mul_i32 s22, s18, {NT*4096}'); e(f's_sub_u32 s82, {16*K}, s22')")
s=s.replace("e(f's_mov_b32 s86, {31 * K + 256}')", "e(f's_mul_i32 s22, s18, {NT*256}'); e(f's_sub_u32 s86, {16*K}, s22')")
# Per-wave LDS destinations mirror each wave's 16-token operand panel.
s=s.replace("e(f'v_add_u32 v9, {BB}, v9 // B LR 0')", "e('v_mov_b32 v102, s99'); e('v_lshlrev_b32 v102, 13, v102'); e('v_add_u32 v9, v102, v9'); e(f'v_add_u32 v9, {BB}, v9 // per-wave B LR 0')")
s=s.replace("e(f'v_add_u32 v11, {BB}, v11 // B LR 1')", "e('v_add_u32 v11, v102, v11'); e(f'v_add_u32 v11, {BB}, v11 // per-wave B LR 1')")
s=s.replace("e('v_lshlrev_b32 v14, 2, v95'); e(f'v_add_u32 v17, {SB0}, v14'); e(f'v_add_u32 v14, {SA0}, v14')", "e('v_lshlrev_b32 v14, 2, v95'); e('v_mov_b32 v102, s99'); e('v_lshlrev_b32 v102, 11, v102'); e('v_add_u32 v14, v102, v14'); e(f'v_add_u32 v17, {SB0}, v14'); e(f'v_add_u32 v14, {SA0}, v14')")
s=s.replace("e('v_lshlrev_b32 v14, 2, v95'); e('v_add_u32 v17, 0x4400, v14 // MXSB LR'); e('v_add_u32 v14, 0x4000, v14 // MXSA LR')", "e('v_lshlrev_b32 v14, 2, v95'); e('v_mov_b32 v102, s99'); e('v_lshlrev_b32 v102, 10, v102'); e('v_add_u32 v14, v102, v14'); e('v_add_u32 v17, 0x1000, v14 // per-wave MXSB LR')")
s=s.replace("{0x4000 + stg}","{0x0 + stg}").replace("{0x4400 + stg}","{0x1000 + stg}")
# Each wave has only two K-subtile accumulator updates instead of eight quadrant updates.
s=s.replace("for i in range(1, 16):", "for i in range(1, 4):")
s=s.replace("for i, off in enumerate([0, 0, 2048, 2048, 4096, 4096, 6144, 6144]):", "for i, off in enumerate([0, 0, 4096, 4096]):")
s=s.replace("for (acc, ai, bi, os_, oh) in [('0:3', 0, 0, '[0,0]', '[0,0]'), ('8:11', 0, 1, '[0,1]', '[0,0]'),\n                                   ('4:7', 1, 0, '[1,0]', '[0,0]'), ('12:15', 1, 1, '[1,1]', '[0,0]'),\n                                   ('0:3', 2, 2, '[0,0]', '[1,1]'), ('8:11', 2, 3, '[0,1]', '[1,1]'),\n                                   ('4:7', 3, 2, '[1,0]', '[1,1]'), ('12:15', 3, 3, '[1,1]', '[1,1]')]:", "e('s_lshl_b32 s22, s101, 4'); e('v_lshrrev_b32 v85, s22, v85 // select token-wave scale');\n    for (acc, ai, bi, os_, oh) in [('0:3', 0, 0, '[0,0]', '[0,0]'), ('0:3', 1, 1, '[0,0]', '[1,1]')]:")
# Four waves publish partials before wave zero elects last-arrival and broadcasts via spare LDS.
start=s.index("e('s_nop 7 // MFMA results -> accvgpr reads')");end=s.index("if a.loader:\n    lpre",start)
epilogue='''e('s_nop 7 // MFMA results -> accvgpr reads')
for i in range(4): e(f'v_accvgpr_read_b32 v{20+i}, acc{i}')
e('v_lshlrev_b32 v94, 4, v0 // wave-major, 4 KiB partial slot')
e(f'buffer_store_dwordx4 v[20:23], v94, s[56:59], 0 offen offset:0'+('' if a.plain else ' sc0 sc1'))
e('s_waitcnt vmcnt(0) // all this wave partial stores complete'); e('s_barrier // all four waves publish before election')
e('s_cmp_eq_u32 s99, 0'); e('s_cbranch_scc0 label_SP_Broadcast')
e('v_mov_b32 v11, 1'); e('s_mov_b64 exec, 1')
e('buffer_atomic_add v11, off, s[60:63], s97 offset:0 '+('sc0' if a.plain else 'sc0 sc1'))
e('s_waitcnt vmcnt(0)'); e('v_mov_b32 v102, 114688'); e('ds_write_b32 v102, v11'); e('s_waitcnt lgkmcnt(0)'); e('s_mov_b64 exec, -1')
e('label_SP_Broadcast:'); e('s_barrier'); e('v_mov_b32 v102, 114688'); e('ds_read_b32 v11, v102'); e('s_waitcnt lgkmcnt(0)'); e('v_readfirstlane_b32 s20, v11')
e(f's_cmp_eq_u32 s20, {SPLITS-1}'); e('s_cbranch_scc1 label_SP_Last'); e('s_endpgm'); e('label_SP_Last:')
e('s_cmp_eq_u32 s99, 0'); e('s_cbranch_scc0 label_SP_NoReset'); e('v_mov_b32 v11, 0'); e('s_mov_b64 exec, 1'); e('buffer_store_dword v11, off, s[60:63], s97 offset:0'+('' if a.plain else ' sc0 sc1')); e('s_mov_b64 exec, -1'); e('label_SP_NoReset:')
for j in range(SPLITS):
 e(f's_mov_b32 s22, {j*4096}'); e(f'buffer_load_dwordx4 v[{20+4*j}:{23+4*j}], v94, s[76:79], s22 offen offset:0 {a.reload}')
for j in range(1,SPLITS):
 e(f's_waitcnt vmcnt({SPLITS-j-1})' if a.pksum else 's_waitcnt vmcnt(0)')
 for i in range(0,4,2): e(f'v_pk_add_f32 v[{20+i}:{21+i}], v[{20+i}:{21+i}], v[{20+4*j+i}:{21+4*j+i}]')
e('s_waitcnt lgkmcnt(0)');e('v_mov_b32 v6, s44');e('v_mul_f32 v6, v6, s74');e('v_mul_f32 v6, v6, s75');e('s_nop 0');e('v_readfirstlane_b32 s74, v6');e('s_mov_b32 s75, 0')
for i in range(0,4,2): e(f'v_pk_mul_f32 v[{20+i}:{21+i}], s[74:75], v[{20+i}:{21+i}] op_sel_hi:[0,1,1]'); e(f'v_pk_add_f32 v[{20+i}:{21+i}], v[{20+i}:{21+i}], 0 op_sel_hi:[1,0]')
e('v_cvt_pk_bf16_f32 v84, v20, v21');e('v_cvt_pk_bf16_f32 v85, v22, v23')
e(f'buffer_store_dwordx2 v[84:85], v92, s[12:15], 0 offen offset:0 {a.out_bits}'.rstrip());e('s_endpgm')
'''
s=s[:start]+epilogue+s[end:]
# Remove paired-quadrant lane permutations; coalesced four-row store needs its direct lane address.
s=s.replace("e('v_lshl_add_u32 v92, v6, 3, v92 // + lane group * 8')", "e('s_lshl_b32 s22, s100, 5'); e('v_add_u32 v92, s22, v92'); e('s_mul_i32 s22, s101, 32'); e('s_mul_i32 s22, s22, s52'); e('v_add_u32 v92, s22, v92')")
s=s.replace("e('s_cmp_eq_u32 s99, 0 // only wave 0 runs the generic one-wave path')\ne('s_cbranch_scc1 label_SP_GenericGo')\ne('s_endpgm')", "e('s_branch label_SP_GenericGo')")
s += '''\n# Raise resources to cover the independent quadrant operands and four-wave coordination.\nsrc=Path(a.out).read_text()\nsrc=re.sub(r'\\.amdhsa_accum_offset \\d+', '.amdhsa_accum_offset 208',src)\nsrc=re.sub(r'\\.amdhsa_next_free_vgpr \\d+', '.amdhsa_next_free_vgpr 212',src)\nsrc=re.sub(r'\\.vgpr_count:\\s+\\d+', '.vgpr_count: 208',src)\nsrc=re.sub(r'\\.amdhsa_next_free_sgpr \\d+', '.amdhsa_next_free_sgpr 102',src)\nsrc=re.sub(r'\\.sgpr_count:\\s+\\d+', '.sgpr_count: 102',src)\nsrc=re.sub(r'\\.amdhsa_group_segment_fixed_size \\d+', '.amdhsa_group_segment_fixed_size 122880',src)\nsrc=re.sub(r'\\.group_segment_fixed_size:\\s+\\d+', '.group_segment_fixed_size: 122880',src)\nPath(a.out).write_text(src)\n'''
s=s.replace('import argparse\n','import argparse\nfrom pathlib import Path\n')
(W/'drivers/port4.py').write_text(s)
print('PORT4_PREPARED')
