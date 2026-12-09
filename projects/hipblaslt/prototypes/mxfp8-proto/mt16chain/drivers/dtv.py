# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""AIHPBLAS-5998 preshuffle enables direct-to-register two-buffer weight lookahead."""
import re
def dtv(s,scale_preload=False,precise=True,wbuf=2,bring=2,bpitch=34816,bbase=16384):
 L=[];e=L.append;issued=[]
 e('// mt16chain preshuffle-to-registers: AIHPBLAS-5998 layout, two weight buffers')
 for reg,val in [(5,0),(46,1),(17,32),(18,1),(19,5120),(28,5120),(32,5120)]:
  e(f's_cmp_eq_u32 s{reg}, {val}');e('s_cbranch_scc0 label_MT16_DTVUnsupported')
 # The supplied weight operand is preshuffled, so refuse unsupported configurations.
 e('v_lshlrev_b32 v1, 4, v0')
 e('s_mov_b32 s62, 16384')
 if bbase!=16384:
  e(f'v_add_u32 v9, {bbase-16384}, v9');e(f'v_add_u32 v11, {bbase-16384}, v11')
 for i in range(4):e(f'v_accvgpr_write acc{i}, 0')
 def wload(t):
  vb=64+(t%wbuf)*64;e(f'// W{t} preshuffled -> v[{vb}:{vb+63}]')
  for i in range(16):
   issued.append(('W',t));e(f'buffer_load_dwordx4 v[{vb+i*4}:{vb+i*4+3}], v1, s[60:63], 0 offen offset:{(i%4)*1024} nt')
   if i%4==3:e('s_add_u32 s60, s60, 4096');e('s_addc_u32 s61, s61, 0')
 def sload(t,pre=False):
  stage=0 if pre else t%2*34816
  for sr,vr,bb in [(68,13,0 if pre else 32768),(72,17,5120 if pre else 33792)]:
   issued.append(('S',t));e(f's_mov_b32 m0, {stage+bb+(t*1024 if pre else 0)}');e(f'buffer_load_dwordx4 v{vr}, s[{sr}:{sr+3}], 0 offen lds')
   e(f's_add_u32 s{sr}, s{sr}, 1024');e(f's_addc_u32 s{sr+1}, s{sr+1}, 0')
 def bload(t):
  stage=t%bring*bpitch;e(f'// B{t} -> LDS stage {t%2}')
  for i in range(8):
   for j in range(2):
    e(f's_mov_b32 m0, {stage+bbase+i*1920+j*1024}')
    issued.append(('B',t));e(f'buffer_load_dwordx4 v{7+j}, s[64:67], 0 offen offset:{i*128} lds')
  e('s_add_u32 s64, s64, 1024');e('s_addc_u32 s65, s65, 0')
  if not scale_preload:sload(t)
 if scale_preload:
  e('// scale-preload: whole five-tile scale panels in unused weight LDS')
  e('v_lshlrev_b32 v15, 2, v0');e('v_add_u32 v19, 5120, v15')
  for t in range(5):sload(t,True)
 wload(0);bload(0);wload(1);bload(1)
 if wbuf==3:wload(2)
 if bring==3:bload(2)
 for t in range(5):
  stage=t%bring*bpitch;e(f'// consume K tile {t}')
  last=max(i for i,x in enumerate(issued) if x[1]==t)
  n=min(62,len(issued)-1-last) if precise else 0
  e(f's_waitcnt vmcnt({n}) // exact completion for tile {t}, later refills remain live');e('s_barrier')
  for i in range(8):
   for j in range(2):e(f'ds_read_b128 v[{192+i*8+j*4}:{195+i*8+j*4}], v{9 if j==0 else 11} offset:{stage+i*2048}')
  for i in range(4):
   off=(t*1024 if scale_preload else stage)+i*256
   e(f'ds_read_b32 v{24+i}, v15 offset:{off}');e(f'ds_read_b32 v{28+i}, v19 offset:{off}')
  e('s_waitcnt lgkmcnt(0)')
  for i in range(4):
   e(f'v_perm_b32 v{24+i}, v{24+i}, v{24+i}, v14');e(f'v_perm_b32 v{28+i}, v{28+i}, v{28+i}, v18')
  if t+bring<5:bload(t+bring)
  vb=64+(t%wbuf)*64
  for i in range(8):e(f'v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[{vb+i*8}:{vb+i*8+7}], v[{192+i*8}:{199+i*8}], acc[0:3], v{24+i//2}, v{28+i//2} op_sel:[0,0] op_sel_hi:[{i%2},{i%2}] cbsz:0 blgp:0')
  if t+wbuf<5:wload(t+wbuf)
 e('s_branch label_Summation_End_0');e('label_MT16_DTVUnsupported:');e('s_endpgm // preshuffled operand cannot enter plain generic fallback')
 start=s.index('// mt16chain prefetch-lookahead:');end=s.index('/* PRELOOP start */',start)
 s=s[:start]+'\n'.join(L)+'\n'+s[end:]
 s=re.sub(r'(\.amdhsa_accum_offset )\d+',r'\g<1>256',s);s=re.sub(r'(\.amdhsa_next_free_vgpr )\d+',r'\g<1>260',s);s=re.sub(r'(\.vgpr_count:\s*)\d+',r'\g<1>260',s)
 return s
