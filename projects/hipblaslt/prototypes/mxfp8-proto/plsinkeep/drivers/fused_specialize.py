# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Specialize the generated fused-store setup under the existing launch guard.

The generated NLL MFMA/store bundle and SkipPostLoopStore exit remain intact.
The structural guard proves regular batch-one ABI, whole-K ownership and constant strides;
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
 a=re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',s).start();b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 # compact group base and lane byte selector are invariant across K tiles.
 n128='m4096n128 fast path:' in f.splitlines()[0]
 mark='v_add_u32 v13, 4096, v13 // compact MXSA LR: panel + 0x100*wave + lane/16\n' if n128 else 'v_add_u32 v13, 0x1000, v13 // compact MXSA LR offset\n';assert mark in f
 f=f.replace(mark,mark+'v_and_b32 v224, 0xfffffffc, v13 // aligned-scale-reads: hoisted compact group address\nv_and_b32 v225, 3, v13\nv_lshlrev_b32 v225, 3, v225 // hoisted group byte selector\n')
 pat=r'v_and_b32 v3, 0xfffffffc, v13 // native aligned scale group\nds_read_b32 v(\d+), v3 offset:(\d+) // MXSA aligned K-half0 group\nds_read_b32 v(\d+), v3 offset:(\d+) // MXSA aligned K-half1 group\n'
 def group(m):
  assert int(m[3])==int(m[1])+1 and int(m[4])==int(m[2])+4
  return f'ds_read_b64 v[{m[1]}:{m[3]}], v224 offset:{m[2]} // aligned scale group, both K halves\n'
 f,n=re.subn(pat,group,f);expected=8 if 'k=2048' in f.splitlines()[0] else 5;assert n==expected,(n,expected)
 f=f.replace('v_and_b32 v5, 3, v13\nv_lshlrev_b32 v5, 3, v5\n','')
 f=re.sub(r'(v_lshrrev_b32 v(?:18|19|211|212|112|113|115|116|168|169|170|171), )v5,',r'\1v225,',f)
 f=f.replace('v[211:212]','v[226:227]')
 f=re.sub(r'\bv211\b','v226',f);f=re.sub(r'\bv212\b','v227',f)
 if n128:
  f=re.sub(r'\bv224\b','v18',f);f=re.sub(r'\bv225\b','v19',f)
 if 'k=2048' in f.splitlines()[0]:
  # All eight weight banks occupy v128..255; invariant address scratch
  # lives in the later generated-store scratch bank instead.
  f=re.sub(r'\bv224\b','v108',f);f=re.sub(r'\bv225\b','v109',f)
  f=f.replace('v[115:116]','v[118:119]');f=re.sub(r'\bv115\b','v118',f);f=re.sub(r'\bv116\b','v119',f)
 tail=s[b:]
 if 'k=2048' in f.splitlines()[0]:
  # The ineligible final-tile MFMA arm consumes the same renamed scale bank.
  # Rename only its operand body, leaving generic store scratch untouched.
  stop=tail.index('v_mov_b32 v240, v24')
  body=tail[:stop];body=re.sub(r'\bv115\b','v118',body);body=re.sub(r'\bv116\b','v119',body)
  tail=body+tail[stop:]
 return recount_local_waits(s[:a]+f+tail)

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
 a=re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',s).start();b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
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

# Public technique name; earlier experiment drivers keep their callable alias.
specialized_epilogue=lean

def specialize_store_setup(s):
 """Specialize optional/batched setup for any guarded generated fused store."""
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 i=f.index('/* Check if custom structure pointer is null */');j=f.index('s_waitcnt 0',i)
 defs=''.join(l for l in f[i:j].splitlines(True) if l.startswith('.set '))
 zeros=''.join(f's_mov_b64 s[{name}:{name}+1], 0 // specialized null optional pointer\n' for name in ['sgprAddressScaleA','sgprAddressScaleB','sgprAddressScaleAlphaVec','sgprAddressBias'])
 zeros+='s_mov_b32 s[sgprBiasType], 0\ns_mov_b32 s[sgprBiasStride], 0\n'
 if '.set sgprActivationType,' in f:zeros+='s_mov_b32 s[sgprActivationType], 0 // guard proves activation none\n'
 if not defs and '.set sgprActivationType,' not in f:zeros=''
 f=f[:i]+'/* specialized-epilogue: null optional pointers and zero batch are proven by the launch guard */\n'+defs+zeros+f[j:]
 i=re.search(r'^s_cmp_eq_u32 s\d+, 3[^\n]*General Batched GEMM',f,re.M).start()
 end=re.search(r'^label_GeneralBatchedGemmSrdInitiationDFused1_End_Preserved:[^\n]*\n',f[i:],re.M);assert end
 j=i+end.end()
 frag=f[i:j];assert 'v_mfma' not in frag
 m=re.search(r'^s_mov_b64 s\[sgprSrdD\+0:sgprSrdD\+0\+1\], s\[sgprAddressD\+0:sgprAddressD\+0\+1\].*\n',frag,re.M);assert m
 f=f[:i]+m[0]+f[j:]
 if '.set sgprActivationType,' in f:
  # The guarded null bias performs only OOB zero loads and zero LDS
  # staging. Preserve the already initialized zero bias operands instead.
  start=f.index('/* Global Write Elements')
  i=re.search(r'^s_waitcnt lgkmcnt\(0\)[^\n]*wait for \d+ bytes of kern args\.',f[start:],re.M).start()+start
  end=re.search(r'^label_Load_Bias_End_Preserved:[^\n]*\n',f[i:],re.M);assert end
  j=i+end.end();assert 'buffer_store' not in f[i:j]
  f=f[:i]+'/* specialized-epilogue: guard proves null bias; zero scratch already initialized */\n'+f[j:]
  i=re.search(r'^s_cmpk_eq_u32 s\[sgprActivationType\],',f,re.M).start()
  end=re.search(r'^label_ActivationSetPCAddrEnd_Preserved:[^\n]*\n',f[i:],re.M);assert end
  j=i+end.end();assert 'buffer_store' not in f[i:j]
  # Native Activation_None is an identity function containing only return.
  assert re.search(r'label_Activation_None_VW4:\ns_setpc_b64 s\[\d+:\d+\]\nlabel_Activation_',s)
  f=f[:i]+'/* specialized-epilogue: generated Activation_None is identity; omit dead dispatch/calls */\n'+f[j:]
  f=re.sub(r'^s_swappc_b64[^\n]*\n','',f,flags=re.M)
 if 'm4096n128 fast path:' not in s:
  i=f.index('s_mov_b32 s2, s13');j=f.index('/* NLL_C1_FUSED start */',i)
  f=f[:i]+'s_mov_b32 s2, s13 // specialized generated WG0\ns_mov_b32 s3, 0 // generated coordinate WG1\ns_mov_b32 s70, 0 // single whole-K owner exit\ns_mov_b32 s71, 0\n'+f[j:]
  f=re.sub(r'^s_and_b32 s\d+, s\[sgprArgType\],[^\n]*\n','',f,flags=re.M)
 if 'm4096n128 fast path:' not in s:
  i=re.search(r'^s_mul_i32 s\d+, MT1,',f,re.M).start();j=f.index('/* PostLoopStoreInNll 4d-3a',i);f=f[:i]+f[j:]
 return s[:a]+f+s[b:]

def orphan_trim(s,n128_full=False):
 """Keep generated orphan stores; remove their dead coordinates/copies."""
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 if 'm4096n128 fast path:' in s:return orphan_activation_trim(s,address_regs=(126,127),repeat_all=True) if n128_full else orphan_n128_trim(s)
 if '.set sgprActivationType,' in f:return orphan_activation_trim(s)
 assert 'buffer_store_dwordx2' in f
 i=f.index('/* computeStoreVgprs */');j=f.index('label_PLSIN_coordsValid_Preserved:',i)
 f=f[:i]+'/* epilogue-trim: orphan stores compute their own addresses; generic coordinates are dead */\n'+f[j:]
 f=re.sub(r'^v_add_lshl_u32 v\d+,[^\n]*sharedAddrVgpr[^\n]*\n','',f,flags=re.M)
 f=re.sub(r'^v_(?:lshrrev_b32|and_b32|mul_lo_u32) v94,[^\n]*\n','',f,flags=re.M)
 out=[];vals={};address=0
 for l in f.splitlines(True):
  m=re.match(r'v_mov_b32 (v\[vgprValuC\+\d+\]), (v\d+).*// copy acc to vreg',l)
  if m:vals[m[1]]=m[2];continue
  if l.startswith('v_cvt_pk_bf16_f32'):
   for dst,src in vals.items():l=l.replace(dst,src)
  if '/* compute per-lane orphan vaddr' in l:address+=1
  if address==2 and re.match(r'^(?:v_(?:and_b32|mul_lo_u32|lshlrev_b32|add_u32|lshrrev_b32) v(?:92|93),|s_mul_i32 s72, s\[sgprWorkGroup0\],|s_mov_b32 s72, 32)',l):continue
  out.append(l)
 return s[:a]+''.join(out)+s[b:]

def orphan_activation_trim(s,address_regs=(94,95),repeat_all=False):
 """DCE around generated N32 orphan stores under null-bias/identity guard."""
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 assert 's_cbranch_scc0 label_PLSKEEP_GenericFinal' in f
 assert re.search(r'label_Activation_None_VW4:\ns_setpc_b64 s\[\d+:\d+\]\nlabel_Activation_',s)
 i=f.index('/* computeStoreVgprs */');j=f.index('label_PLSIN_coordsValid_Preserved:',i)
 f=f[:i]+'/* epilogue-trim: orphan addresses make generic coordinates dead */\n'+f[j:]
 # Dead bias/shared-address setup; the generated orphan address is retained.
 f=re.sub(r'^s_mul_i32 s80, 32, s\[sgprWorkGroup0\][^\n]*\n','',f,flags=re.M)
 f=re.sub(r'^v_(?:sub_u32|lshlrev_b32) v85,[^\n]*\n','',f,flags=re.M)
 f=re.sub(r'^v_add_lshl_u32 v82,[^\n]*sharedAddrVgpr[^\n]*\n','',f,flags=re.M)
 f=re.sub(r'^v_(?:lshrrev_b32|and_b32|mul_lo_u32) v96,[^\n]*\n','',f,flags=re.M)
 base=int(re.search(r'^\.set vgprValuC, (\d+)',f,re.M)[1]);values={}
 def ids(arg):
  q=re.fullmatch(r'v\[([^]:]+)(?::([^]]+))?\]|v(\d+)',arg)
  if not q:return None
  if q[3]:return [int(q[3])]
  ev=lambda e:sum(int(x) for x in e.replace('vgprValuC',str(base)).split('+'))
  lo=ev(q[1]);hi=ev(q[2]) if q[2] else lo;return list(range(lo,hi+1))
 def resolve(v):return values.get(v,v)
 def source(arg):
  vs=ids(arg)
  if not vs:return arg
  rs=[resolve(v) for v in vs];assert rs==list(range(rs[0],rs[0]+len(rs))),rs
  return 'v'+str(rs[0]) if len(rs)==1 else f'v[{rs[0]}:{rs[-1]}]'
 out=[];address=0
 for l in f.splitlines(True):
  if '/* compute per-lane orphan vaddr' in l:address+=1
  if (address>1 if repeat_all else address==2) and re.match(r'^(?:v_(?:and_b32|mul_lo_u32|lshlrev_b32|add_u32|lshrrev_b32) v(?:'+str(address_regs[0])+'|'+str(address_regs[1])+r'),|s_mul_i32 s80, s\[sgprWorkGroup0\],|s_mov_b32 s80, 32)',l):continue
  m=re.match(r'v_mov_b(?:32|64) (\S+), (\S+)',l)
  if m and ids(m[1]) and ids(m[2]):
   dst=ids(m[1]);src=ids(m[2]);assert len(dst)==len(src)
   for d,v in zip(dst,src):values[d]=resolve(v)
   continue
  if l.startswith(('v_cvt_pk_bf16_f32','v_pk_add_f32')):
   code,sep,comment=l.partition('//');parts=code.rstrip().split(', ')
   for k in range(1,len(parts)):parts[k]=source(parts[k])
   l=', '.join(parts)+(' '+sep+comment if sep else '\n')
   dst=ids(parts[0].split()[-1])
   if dst:
    for d in dst:values.pop(d,None)
  out.append(l)
 return s[:a]+''.join(out)+s[b:]


def minimal_n128_setup(s):
 """Specialize dead fixed-K/StreamK restore; retain generated store coordinates."""
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('/* NLL_C1_FUSED start */',a)
 f=s[a:b]
 f=re.sub(r'^s_mov_b32 s(?:4|5|6|18|19|38|43|68|69),[^\n]*\n','',f,flags=re.M)
 f=re.sub(r'^s_mov_b64 s\[36:37\],[^\n]*\n','',f,flags=re.M)
 f=re.sub(r'^s_add(?:c)?_u32 s[01],[^\n]*\n','',f,flags=re.M)
 f=re.sub(r'^v_mov_b32 v[1-6],[^\n]*\n','',f,flags=re.M)
 s=s[:a]+f+s[b:]
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('label_PLSKEEP_GenericFinal:',a)
 f=re.sub(r'^s_and_b32 s\d+, s\[sgprArgType\],[^\n]*\n','',s[a:b],flags=re.M)
 return s[:a]+f+s[b:]


def orphan_n128_trim(s):
 """Preserve timed accumulator snapshots in the interleaved N128 store."""
 a=s.index('/* PLSKEEP generated fused NLL:');b=s.index('label_PLSKEEP_GenericFinal:',a);f=s[a:b]
 i=f.index('/* computeStoreVgprs */');j=f.index('label_PLSIN_coordsValid_Preserved:',i)
 f=f[:i]+'/* epilogue-trim: orphan store computes its own coordinates; preserve interleaved accumulator snapshots */\n'+f[j:]
 return s[:a]+f+s[b:]
