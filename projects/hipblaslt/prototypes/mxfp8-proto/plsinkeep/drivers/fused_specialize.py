# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Specialize the generated fused-store setup under the existing launch guard.

The generated NLL MFMA/store bundle and SkipPostLoopStore exit remain intact.
The structural guard proves regular nonbatched ABI, WG1=WG2=0, constant strides;
its epilogue flag proves null optional pointers and activation none.
"""
import re

def lean(s):
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 # Generated optional-epilogue loads have no consumers for this native
 # MIArchVgpr one-wave beta0/null-bias/activation-none store bundle.
 i=f.index('/* Check if custom structure pointer is null */');j=f.index('s_waitcnt 0',i)
 f=f[:i]+'/* lean-epilogue: guard proves null optional pointers and zero batch; omit unused epilogue loads and batch address setup */\n'+f[j:]
 # The native generated block's full-tile coordinates are retained. Remove
 # unused C coordinates, masked wave arithmetic (one wave), and lane math
 # that serves only paired dwordx4 stores (this tile uses orphan dwordx2).
 lines=[]
 for l in f.splitlines(True):
  if l.startswith('v_mul_lo_u32 v89,'):continue
  if re.match(r'v_(?:lshrrev|and|mul_lo)_\w+ v102,',l):continue
  lines.append(l)
 f=''.join(lines)
 # After the guarded regular/null epilogue setup is specialized, only WG0
 # and the persistent-exit counters need re-establishment from the hook.
 i=f.index('s_mov_b32 s2, s13');j=f.index('/* NLL_C1_FUSED start */',i)
 f=f[:i]+'s_mov_b32 s2, s13 // lean generated store setup: WG0\ns_mov_b32 s70, 0 // validated single-tile owner exit\ns_mov_b32 s71, 0\n'+f[j:]
 f=re.sub(r'^s_and_b32 s14, s\[sgprArgType\],[^\n]*\n','',f,flags=re.M)
 # WG1=0, flags=null, ArgType=0: keep original regular SRD initialization.
 i=f.index('s_cmp_eq_u32 s14, 3');j=f.index('/* NLL_C1_FUSED end */',i)
 frag=f[i:j];m=re.search(r'^s_mov_b64 s\[sgprSrdD\+0:sgprSrdD\+0\+1\], s\[sgprAddressD\+0:sgprAddressD\+0\+1\].*\n',frag,re.M);assert m
 f=f[:i]+m[0]+f[j:]
 i=f.index('s_mul_i32 s82, MT1');j=f.index('/* PostLoopStoreInNll 4d-3a',i)
 f=f[:i]+f[j:]
 return s[:a]+f+s[b:]

def trim(s):
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 # Dependency-aware waits: native half1 read completion already occurs;
 # final tile has no global requests and a one-wave tile needs no barriers.
 f=re.sub(r'^s_barrier[^\n]*\n','',f,flags=re.M)
 f=re.sub(r'^s_waitcnt vmcnt\(0\)[^\n]*\n','',f,flags=re.M)
 # Retain LDS waits and conversion/store hazards, including final drain.
 return s[:a]+f+s[b:]

def aligned_hoist(s):
 a=s.index('/* ===== s5120 fast path:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 # compact group base and lane byte selector are invariant across K tiles.
 mark='v_add_u32 v13, 0x1000, v13 // compact MXSA LR offset\n';assert mark in f
 f=f.replace(mark,mark+'v_and_b32 v224, 0xfffffffc, v13 // aligned-scale-reads: hoisted compact group address\nv_and_b32 v225, 3, v13\nv_lshlrev_b32 v225, 3, v225 // hoisted group byte selector\n')
 pat=r'v_and_b32 v3, 0xfffffffc, v13 // native aligned scale group\nds_read_b32 v(\d+), v3 offset:(\d+) // MXSA aligned K-half0 group\nds_read_b32 v(\d+), v3 offset:(\d+) // MXSA aligned K-half1 group\n'
 def group(m):
  assert int(m[3])==int(m[1])+1 and int(m[4])==int(m[2])+4
  return f'ds_read_b64 v[{m[1]}:{m[3]}], v224 offset:{m[2]} // aligned scale group, both K halves\n'
 f,n=re.subn(pat,group,f);assert n==5,n
 f=f.replace('v_and_b32 v5, 3, v13\nv_lshlrev_b32 v5, 3, v5\n','')
 f=re.sub(r'(v_lshrrev_b32 v(?:18|19|211|212), )v5,',r'\1v225,',f)
 f=f.replace('v[211:212]','v[226:227]')
 f=re.sub(r'\bv211\b','v226',f);f=re.sub(r'\bv212\b','v227',f)
 return recount_local_waits(s[:a]+f+s[b:])

def vector_trim(s):
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 # This generated one-wave parent uses orphan b64 stores, whose own lane
 # address calculation is independent of the generic store coordinates.
 i=f.index('/* computeStoreVgprs */');j=f.index('label_PLSIN_coordsValid_Preserved:',i)
 f=f[:i]+'/* epilogue-trim: orphan b64 store computes its own address; omit dead generic coordinates */\n'+f[j:]
 f=re.sub(r'^v_add_lshl_u32 v91, v90, v87, 1[^\n]*\n','',f,flags=re.M)
 out=[];vals={};batch=0;addr=0
 for l in f.splitlines(True):
  m=re.match(r'v_mov_b32 (v\[vgprValuC\+\d+\]), (v\d+).*// copy MI out reg',l)
  if m:vals[m[1]]=m[2];continue
  if l.startswith('v_cvt_pk_bf16_f32'):
   for dst,src in vals.items():l=l.replace(dst,src)
  if '/* compute per-lane orphan vaddr' in l:addr+=1
  if addr==2 and l.startswith(('v_and_b32 v100,','v_mul_lo_u32 v101,','v_lshlrev_b32 v100,','v_add_u32 v100,','s_mul_i32 s80, s[sgprWorkGroup0],')):continue
  out.append(l)
 f=''.join(out)
 return s[:a]+f+s[b:]

def recount_local_waits(s):
 from native_features import regs
 a=s.index('/* ===== s5120 fast path:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 if 'lgp=1' not in f.splitlines()[0]:return s
 lines=f.splitlines(True);queue=[];out=[]
 for i,l in enumerate(lines):
  if l.startswith('ds_read'):queue.append(regs(l.split(',',1)[0]))
  if re.match(r's_waitcnt lgkmcnt\(\d+\) // native LDS reads',l):
   nxt=next(x for x in lines[i+1:] if x.startswith('v_mfma'));use=regs(nxt.split(',',1)[1])
   matches=[j for j,q in enumerate(queue) if q&use];assert matches,(l,nxt)
   count=min(15,len(queue)-1-max(matches));l=re.sub(r'lgkmcnt\(\d+\)',f'lgkmcnt({count})',l)
  out.append(l)
 return s[:a]+''.join(out)+s[b:]
