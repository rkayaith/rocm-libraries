# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Two-stage, whole-DU lookahead on the MT16 DU1024 generated LDS layout."""
import re
def ring(s):
 L=[];e=L.append
 e('// mt16chain prefetch-lookahead: fixed five DU1024 tiles, two LDS stages')
 for reg,val in [(5,0),(46,1),(17,32),(18,1),(19,5120),(28,5120),(32,5120)]:
  e(f's_cmp_eq_u32 s{reg}, {val}');e('s_cbranch_scc0 label_MT16_RingGeneric')
 for i in range(4):e(f'v_accvgpr_write acc{i}, 0')
 def load(t):
  stage=(t%2)*34816
  e(f'// ring refill K tile {t} -> LDS stage {t%2}')
  for sr,vr,bb in [(60,(1,2),0),(64,(7,8),16384)]:
   for i in range(8):
    for j in range(2):
     e(f's_mov_b32 m0, {stage+bb+i*1920+j*1024}')
     e(f'buffer_load_dwordx4 v{vr[j]}, s[{sr}:{sr+3}], 0 offen offset:{i*128} '+('nt ' if sr==60 else '')+'lds')
   e(f's_add_u32 s{sr}, s{sr}, 1024');e(f's_addc_u32 s{sr+1}, s{sr+1}, 0')
  for sr,vr,bb in [(68,13,32768),(72,17,33792)]:
   e(f's_mov_b32 m0, {stage+bb}');e(f'buffer_load_dwordx4 v{vr}, s[{sr}:{sr+3}], 0 offen lds')
   e(f's_add_u32 s{sr}, s{sr}, 1024');e(f's_addc_u32 s{sr+1}, s{sr+1}, 0')
 load(0);load(1)
 for t in range(5):
  stage=(t%2)*34816;e(f'// consume K tile {t}')
  e('s_waitcnt vmcnt(0)');e('s_barrier')
  for i in range(8):
   for base,vr in [(64,(3,5)),(128,(9,11))]:
    for j in range(2):e(f'ds_read_b128 v[{base+i*8+j*4}:{base+i*8+j*4+3}], v{vr[j]} offset:{stage+i*2048}')
  for i in range(4):
   e(f'ds_read_b32 v{24+i}, v15 offset:{stage+i*256}')
   e(f'ds_read_b32 v{28+i}, v19 offset:{stage+i*256}')
  e('s_waitcnt lgkmcnt(0)')
  for i in range(4):
   e(f'v_perm_b32 v{24+i}, v{24+i}, v{24+i}, v14')
   e(f'v_perm_b32 v{28+i}, v{28+i}, v{28+i}, v18')
  if t+2<5:load(t+2)
  for i in range(8):
   e(f'v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[{64+i*8}:{71+i*8}], v[{128+i*8}:{135+i*8}], acc[0:3], v{24+i//2}, v{28+i//2} op_sel:[0,0] op_sel_hi:[{i%2},{i%2}] cbsz:0 blgp:0')
 e('s_branch label_Summation_End_0');e('label_MT16_RingGeneric:')
 s=s.replace('/* PRELOOP start */','\n'.join(L)+'\n/* PRELOOP start */',1)
 s=re.sub(r'(\.amdhsa_accum_offset )\d+',r'\g<1>192',s)
 s=re.sub(r'(\.amdhsa_next_free_vgpr )\d+',r'\g<1>196',s)
 s=re.sub(r'(\.vgpr_count:\s*)\d+',r'\g<1>196',s)
 return s
