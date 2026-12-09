# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,hashlib,shutil,difflib
W=Path(__file__).resolve().parents[1];B=W.parent;GEN='0dc576dd7fcbe34f99044e09748805557abd2e05'
for d in ['specs','results','kernels','inputs','generator']:(W/d).mkdir(exist_ok=True)

sha=lambda t:hashlib.sha256(t.encode()).hexdigest()
def write(p,t):p.parent.mkdir(parents=True,exist_ok=True);p.write_text(t)
def graft(old,new,M,N):
 # Retain precisely the hand-written guarded path; replace all generated
 # dispatch, loops and fallback with the pinned branch-generated parent.
 a=old.index('/* ===== ',old.index('label_Preload_Offset_Start:'));e=old.index('/* ===== end ',a);e=old.index('\n',e)+1;fast=old[a:e]
 target=re.search(r'^label_Summation_End_\d+:',new,re.M)[0][:-1]
 fast=fast.replace('label_Summation_End_6',target)
 fast=fast.replace('s_branch '+target,f's_mov_b32 s[sgprNumWorkGroups0], {M//32} // plsin2: restore shared epilogue tile count\ns_mov_b32 s[sgprNumWorkGroups1], {N//(64 if N==128 else 32)} // plsin2: restore shared epilogue tile count\ns_mov_b32 s[sgprPostLoopFusedStore], 0 // plsin2: shared epilogue must load its store arguments\ns_branch '+target)
 for key in ['amdhsa_accum_offset','amdhsa_next_free_vgpr','amdhsa_next_free_sgpr','amdhsa_group_segment_fixed_size']:
  pat=r'(\.'+key+r'\s+)(\d+)';v=max(int(re.search(pat,old)[2]),int(re.search(pat,new)[2]));new=re.sub(pat,lambda m:m[1]+str(v),new,count=1)
 for key in ['.vgpr_count','.sgpr_count','.group_segment_fixed_size']:
  pat=r'('+re.escape(key)+r':\s+)(\d+)';v=max(int(re.search(pat,old)[2]),int(re.search(pat,new)[2]));new=re.sub(pat,lambda m:m[1]+str(v),new,count=1)
 if 'label_UNB_FixedSchedule:' in old:
  # At the preloop branch tile coordinates are decoded into WorkGroup0/1.
  # Recover the same mapped persistent rank without the removed s72 alias.
  bridge=f's_mul_i32 s13, s[sgprWorkGroup0], {N//(64 if N==128 else 32)}\ns_add_u32 s13, s13, s[sgprWorkGroup1]\n'
  s=old.index('s_sub_u32 s0, s0, 16 // return to preloaded argument base');t=old.index('/* PRELOOP start */',s)
  bridge+=old[s:t].replace('s_mov_b32 s5, s42 // grid',f's_mov_b32 s5, {256 if N==128 else 160} // plsin2: restore grid after branch scratch reuse').replace('s_branch label_UNB_FixedSchedule',f's_mov_b32 s38, {1280//256 if N==128 else 2048//256} // plsin2: restore ItersPerTile\ns_mov_b32 s41, {1280//256 if N==128 else 2048//256} // plsin2: restore SKItersPerWG\ns_mov_b32 s42, {256 if N==128 else 160} // plsin2: restore skGrid\ns_mov_b32 s43, {M//32*(N//(64 if N==128 else 32))} // plsin2: restore skTiles\ns_branch label_UNB_FixedSchedule')
  new=new.replace('/* PRELOOP start */',bridge+'/* PRELOOP start */',1)
  new=new.replace('label_ASM_End:', 'label_UNB_FixedSchedule:\n'+fast+'label_ASM_End:',1)
 else:new=new.replace('label_Preload_Offset_Start:\n','label_Preload_Offset_Start:\n'+fast,1)
 return new
