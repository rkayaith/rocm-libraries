# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,re
src,dst=sys.argv[1:3];x4='x4' in sys.argv[3:];s=Path(src).read_text()
# Existing fall-back full-tile lean store uses the branch's post-loop SGPR aliases; preserve every stock fallback.
# Fused NLL eligibility already proves alpha=1,beta=0, full tile, no activation/bias/scales. Put the same lean conversion/store at each fused NLL end.
NI,NJ=2,6;acc=lambda i,j:8*j+4*i
c=['/* rb3: lean store in branch fused NLL; eligibility already checked by generated path */','s_waitcnt lgkmcnt(0)']
c += [f'v_accvgpr_read_b32 v{120+k}, acc{k}' for k in range(48)]
c += ['v_and_b32 v192, 63, v[vgprSerial]','v_lshrrev_b32 v193, 4, v192','v_lshlrev_b32 v193, 2, v193']
if x4:c+=['v_lshrrev_b32 v193, 4, v192','v_and_b32 v196, 1, v193','v_lshrrev_b32 v193, 1, v193','v_lshlrev_b32 v193, 3, v193','v_lshl_add_u32 v193, v196, 4, v193']
c+=['s_mul_i32 s8, s[sgprWorkGroup0], 128','v_add_u32 v193, s8, v193','v_and_b32 v194, 15, v192','v_lshrrev_b32 v195, 6, v[vgprSerial]','v_lshlrev_b32 v195, 5, v195','v_add_u32 v193, v193, v195','v_mul_lo_u32 v195, v194, s[sgprStridesD]','v_add_u32 v195, v195, v193','v_lshlrev_b32 v195, 1, v195']
for j in range(NJ):
 for i in range(NI):
  k=120+acc(i,j);p=168+(acc(i,j)>>1)
  c += [f'v_add_f32 v{k+r}, 0, v{k+r}' for r in range(4)]
  c += [f'v_cvt_pk_bf16_f32 v{p}, v{k}, v{k+1}',f'v_cvt_pk_bf16_f32 v{p+1}, v{k+2}, v{k+3}']
c+=['s_lshl_b32 s9, s[sgprStridesD], 5']
if x4:
 for j in range(NJ):
  a=168+(acc(0,j)>>1);c+=[f'v_permlane16_swap_b32 v{a}, v{a+2}',f'v_permlane16_swap_b32 v{a+1}, v{a+3}']
 c+=['s_nop 1']
for j in range(NJ):
 if j:c+=[f's_mul_i32 s8, s9, {j}']
 for i in range(1 if x4 else 2):
  a=168+(acc(i,j)>>1);n=4 if x4 else 2
  c+=[f'buffer_store_dwordx{n} v[{a}:{a+n-1}], v195, s[sgprSrdD:sgprSrdD+3], {"s8" if j else "0"} offen offset:{32*i}']
c+=['s_branch label_PersistentLoopClose']
for q in [0,1]:
 key=f'/* NLL_C{q}_FUSED end */';assert s.count(key)==1;tail=s[s.index(key):s.index(f'label_NLL_C{q}_PlainNLL:',s.index(key))];mf=[l for l in tail.splitlines() if l.startswith('v_mfma_scale')];assert len(mf)==8;s=s.replace(key,key+'\n'+'\n'.join(['s_waitcnt lgkmcnt(0)',*mf,*c]))
Path(dst).write_text(s);print('LEAN_BRANCH',dst,x4)
