# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve generated fused NLL stores and layout-aware generic epilogues."""
from pathlib import Path
import json,re,hashlib,difflib,os
from native_features import native
import rebuild
from inherit_parameters import inherit
from reparent import raw_stock,one_wave
from specialize import specialize as generated_specialize
from unroll import unroll as generated_unroll
W=Path(__file__).resolve().parents[1]

def bounds(s):
 a=re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',s).start();b=s.index('/* ===== end ',a);return a,b

def aliases(s):return '\n'.join(l for l in s.splitlines() if l.startswith('.set '))+'\n'

def generated_block(s):
 a=s.index('/* NLL_C1_FUSED start */');b=s.index('label_NLL_C1_PlainNLL:',a);return s[a:b]

def restore_for(s):
 a,b=bounds(s);f=s[a:b];i=f.index('s_mov_b32 s2,',f.rindex('v_mfma'));j=f.index('s_branch label_Summation_End_24',i)
 return re.sub(r'^s_mov_b32 s45, 0[^\n]*\n','',f[i:j],flags=re.M)

def guard(f):
 i=f.index('s_waitcnt lgkmcnt(0) // kernargs');j=f.index('s_cbranch_scc0 label_FP_Fallback',i)+len('s_cbranch_scc0 label_FP_Fallback');old=f[i:j];ls=old.splitlines();structural=[];ep=[];skip=False
 for l in ls:
  if skip:skip=False;continue
  if re.match(r's_or_b32 s92, s92, s(?:6[789]|7[0-5])\b',l):
   ep.append(l)
   continue
  if re.match(r's_xor_b32 s94, s(?:44|45),',l):
   ep.append(l);skip=True;ep.append('s_or_b32 s92, s92, s94');continue
  structural.append(l)
 # Always compute alpha eligibility here; epilogue-trim no longer owns it.
 if not any('s44,' in l for l in ep):ep+=['s_xor_b32 s94, s44, 0x3f800000','s_or_b32 s92, s92, s94']
 new='\n'.join(structural)+'\n/* PLSKEEP eligibility: structural guard passed; s92 carries epilogue ineligibility through K */\n'+'\n'.join(ep)
 assert not re.search(r'^s_\w+ s92[, ]',f[j:],re.M)
 return f[:i]+new+f[j:]

def raw_fallback(f):
 # All original preloaded/system WG coordinates remain untouched. Restore
 # preload arguments from memory, drain speculative loads, then use stock entry.
 i=f.index('label_FP_Fallback:')
 return f[:i]+'''label_FP_Fallback:
label_FP_Fallback_Pre:
s_waitcnt 0 // drain speculative LDS/global reads before restarting stock setup
s_barrier
s_load_dwordx2 s[2:3], s[0:1], 0
s_load_dwordx8 s[4:11], s[0:1], 8
s_load_dword s12, s[0:1], 40
s_waitcnt lgkmcnt(0)
'''

def ring(s,restore_source=None,template=None):
 a,b=bounds(s);f=guard(s[a:b]);matches=list(re.finditer(r'^v_mfma[^\n]+',f,re.M));g=generated_block(template or s);gm=list(re.finditer(r'^v_mfma[^\n]+',g,re.M));last=matches[-len(gm):];assert len(gm) in [4,8];assert all('v[' in m.group() for m in last)
 restore=restore_for(restore_source or s)
 if template:restore=restore.replace('s[sgprNumWorkGroups0], 128','s[sgprNumWorkGroups0], 256')
 r1=restore.replace('s[sgprPostLoopFusedStore], 0','s[sgprPostLoopFusedStore], 1')

 g='\n'.join(l for l in g.splitlines() if not l.startswith(('ds_read','v_perm_b32','v_xor_b32 v10','v_xor_b32 v12','v_xor_b32 v15','v_xor_b32 v17','v_xor_b32 v21','v_xor_b32 v24')))+'\n'
 gm=list(re.finditer(r'^v_mfma[^\n]+',g,re.M))
 for k,(old,new) in reversed(list(enumerate(zip(gm,last)))):
  extra=f[new.end():last[k+1].start()] if k+1<len(last) else ''
  g=g[:old.start()]+new.group()+ '\n'+extra+g[old.end():]
 if template:
  accbase=min(int(m[1]) for m in re.finditer(r'^v_mfma\w+ v\[(\d+):',template,re.M))
  g=re.sub(r'(v_mov_b32\s+[^,\n]+), v(\d+)(\s+// (?:copy MI out reg|Rearrange MI out reg))',lambda m:m[1]+f', v{24+int(m[2])-accbase}'+m[3],g)
  g=re.sub(r'(v_mov_b32\s+[^,\n]+), v\[vgprValuC\+(\d+)\](\s+// (?:copy MI out reg|Rearrange MI out reg))',lambda m:m[1]+f', v{24+int(m[2])}'+m[3],g)
  g=re.sub(r'^v_xor_b32[^\n]*\n','',g,flags=re.M)
  r1=r1.replace('s[sgprNumWorkGroups0], 128','s[sgprNumWorkGroups0], 256')
 g=re.sub(r'v_accvgpr_read(?:_b32)?\s+([^,\n]+),\s*acc(?:\[(\d+)\]|(\d+))',lambda m:f'v_mov_b32 {m[1]}, v{24+int(m[2] or m[3])}',g)
 # Null bias is proven by eligibility. The stock fused block assumes its
 # bias scratch VGPRs start at zero; replacement operand registers overlap.
 bias_regs=set()
 for m in re.finditer(r'^v_pk_add_f32[^\n]*v\[(\d+):(\d+)\][^\n]*// C \+= bias',g,re.M):
  bias_regs.update(range(int(m[1]),int(m[2])+1))
 if bias_regs:
  g=g.replace('/* NLL_C1_FUSED end */','/* NLL_C1_FUSED end */\n'+ '\n'.join(f'v_mov_b32 v{v}, 0 // PLSKEEP null-bias scratch initialization after final MFMA' for v in sorted(bias_regs)))
 g=re.sub(r's_lshr_b32 s\d+, s\[sgprSizesSum\+0\], 0x8[^\n]*\ns_cmp_ge_u32 s\d+, 2[^\n]*\ns_cbranch_scc1 label_PLSIN_coordsValid[^\n]*\n','',g)
 assert 's_cbranch_scc1 label_PLSIN_coordsValid' not in g
 defined=set(re.findall(r'^(label_[A-Za-z0-9_]+):',g,re.M)) - {'label_SkipPostLoopStore'}
 g=re.sub(r'\blabel_[A-Za-z0-9_]+',lambda m:m[0]+'_Preserved' if m[0] in defined else m[0],g)
 opts=dict(x.split('=',1) for x in re.search(r'/\* ===== (?:s5120|m4096n128) fast path: (.*?) =====',f).group(1).split())
 if opts.get('st')=='plain':g=re.sub(r'(buffer_store[^\n]*) nt',r'\1',g)
 if opts.get('a1')=='1':
  value_base=int(re.search(r'^\.set vgprValuC, (\d+)',g,re.M)[1]) if re.search(r'^\.set vgprValuC, (\d+)',g,re.M) else None
  trimmed=[]
  for l in g.splitlines():
   if l.startswith('v_pk_add_f32') and ('C += bias' in l or 'zero' in l):
    m=re.match(r'v_pk_add_f32 (\S+), (\S+), (\S+)',l);assert m,l
    dst=m[1];src=m[3]
    resolved=src.replace('vgprValuC',str(value_base)) if value_base is not None else src
    def vrange(x):
     z=re.fullmatch(r'v\[([0-9+]+):([0-9+]+)\]',x)
     return tuple(sum(map(int,t.split('+'))) for t in z.groups()) if z else None
    if vrange(dst)!=vrange(resolved) or vrange(dst) is None:trimmed.append(f'v_mov_b64 {dst}, {src} // trim zero bias add; preserve activation input destination')
   else:trimmed.append(l)
  g='\n'.join(trimmed)+'\n'
 snapshot_wide=''
 if opts.get('st')=='wide':
  # Modify the generated FUSED-NLL store bundle in place. Its scalar setup
  # and output-copy mapping still run; the final store width is the only
  # delivery change. Preserve the hook's validated wide address/SRD across
  # the generated optional-epilogue argument scratch.
  snapshot_wide='\n'.join(f'v_mov_b32 v{228+j}, s{60+j}' for j in range(4))+'\nv_mov_b32 v232, v22\n'
  g=re.sub(r'^buffer_store_dwordx2[^\n]*\n','',g,flags=re.M)
  g=re.sub(r'^v_cvt_pk_bf16_f32[^\n]*\n','',g,flags=re.M)
  extra='\n'.join(f'v_readfirstlane_b32 s{60+j}, v{228+j}' for j in range(4))+'\nv_mov_b32 v22, v232\n'
  extra+='s_nop 7\ns_nop 3\n'
  extra+='\n'.join(f'v_cvt_pk_bf16_f32 v{104+j}, v{24+2*j}, v{25+2*j}' for j in range(8))+'\n'
  extra+='v_permlane16_swap_b32 v104, v106\nv_permlane16_swap_b32 v105, v107\ns_nop 0\nbuffer_store_dwordx4 v[104:107], v22, s[60:63], 0 offen offset:0\nv_permlane16_swap_b32 v108, v110\nv_permlane16_swap_b32 v109, v111\ns_add_u32 s60, s60, 262144\ns_addc_u32 s61, s61, 0\ns_nop 0\nbuffer_store_dwordx4 v[108:111], v22, s[60:63], 0 offen offset:0\n'
  if opts.get('wst')=='nt':extra=re.sub(r'(buffer_store_dwordx4[^\n]*)(\n)',r'\1 nt\2',extra)
  mark='s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads'
  assert mark in g;g=g.replace(mark,extra+mark,1)
 block='/* PLSKEEP generated fused NLL: original scalar setup interleaved with substituted final-tile MFMAs */\ns_cmp_eq_u32 s92, 0\ns_cbranch_scc0 label_PLSKEEP_GenericFinal\n'+aliases((template or s)[:(template or s).index('/* NLL_C1_FUSED start */')])+snapshot_wide+r1+g
 block+='label_PLSKEEP_GenericFinal:\n'+f[last[0].start():last[-1].end()]+'\ns_nop 7\ns_nop 7\ns_nop 3\n'+'\n'.join(f'v_mov_b32 v{240+j}, v{24+j}' for j in range(8 if len(gm)==4 else 16))+'\n'+restore+'s_branch label_Summation_End_24\n'
 f=raw_fallback(f[:last[0].start()]+block+f[f.index('label_FP_Fallback:',last[-1].end()):])
 out=s[:a]+f+aliases(s[:a])+s[b:]
 i=out.index('label_Summation_End_24:');post=out[i:]
 post=re.sub(r'v_accvgpr_read(?:_b32)?\s+([^,\n]+),\s*acc(?:\[(\d+)\]|(\d+))',lambda m:f'v_mov_b32 {m[1]}, v{240+int(m[2] or m[3])}',post)
 return out[:i]+post

def lean(s,parent_ring):
 a,b=bounds(s);f=guard(s[a:b]);matches=list(re.finditer(r'^v_mfma[^\n]+',f,re.M));n=len(list(re.finditer(r'^v_mfma[^\n]+',generated_block(parent_ring),re.M)));last=matches[-n:];tail=f[last[-1].end():f.index('label_FP_Fallback:',last[-1].end())]
 # Generated fused NLL never multiplies alpha. Do not recover that later.
 tail='\n'.join(l for l in tail.splitlines() if not (l.startswith('v_pk_mul_f32') and 's[44:45]' in l))+'\n'
 restore=restore_for(parent_ring)
 # VGPR accumulator rows keep their resource saving. Generic epilogue reads
 # snapshots in high unused VGPRs, instead of introducing a new AGPR bank.
 snapshot=[];vgpr_acc='acc[' not in last[0].group();mapping={}
 if vgpr_acc:
  for m in last:
   d=re.match(r'v_mfma\w+ v\[(\d+):(\d+)\]',m.group());assert d
   for v in range(int(d[1]),int(d[2])+1):mapping[v]=240+v-min(int(re.match(r'v_mfma\w+ v\[(\d+)',x.group())[1]) for x in last)
  snapshot=[f'v_mov_b32 v{dst}, v{src}' for src,dst in sorted(mapping.items())]
 block='/* PLSKEEP lean fused NLL: addresses already prepared; same BF16 store family, no alpha multiply */\ns_cmp_eq_u32 s92, 0\ns_cbranch_scc0 label_PLSKEEP_GenericFinal\n'+f[last[0].start():last[-1].end()]+tail
 block+='label_PLSKEEP_GenericFinal:\n'+f[last[0].start():last[-1].end()]+'\ns_nop 7\ns_nop 7\ns_nop 3\n'+'\n'.join(snapshot)+'\n'+restore+'s_branch label_Summation_End_24\n'
 f=raw_fallback(f[:last[0].start()]+block+f[f.index('label_FP_Fallback:',last[-1].end()):]);out=s[:a]+f+aliases(s[:a])+s[b:]
 if vgpr_acc:
  i=out.index('label_Summation_End_24:');post=out[i:]
  post=re.sub(r'v_accvgpr_read(?:_b32)?\s+([^,\n]+),\s*acc(?:\[(\d+)\]|(\d+))',lambda m:f'v_mov_b32 {m[1]}, v{240+int(m[2] or m[3])}',post)
  out=out[:i]+post
 # Fixed one-wave all-CU geometry needs a 16-row post-loop descriptor.
 opts=dict(x.split('=',1) for x in re.search(r'/\* ===== s5120 fast path: (.*?) =====',out).group(1).split()) if 's5120 fast path:' in out else {}
 if opts.get('waves')=='1':
  i=out.index('label_Summation_End_24:');post=out[i:];post='.set MT0, 16 // PLSKEEP generic fallback matches replacement 16-row tile\n'+post
  post=re.sub(r'(s_mul_i32 s\d+, )32(, s\[sgprWorkGroup0\])',r'\g<1>16\2',post)
  post=re.sub(r'(s_mul_i32 s\d+, s\[sgprWorkGroup0\], )64',r'\g<1>32',post)
  out=out[:i]+post

 return out

def specialized(s,parent):
 if 'label_specfirst_invalid:' not in s:return s
 # Guard failure occurs after the initial +16 kernarg shift, before changing
 # the original system workgroup SGPRs. Reload the preload dwords and run the
 # original generated prologue, with its dynamic eligibility/generic paths.
 a=parent.index('label_Preload_Offset_Start:');stock=parent[a:]
 stock=re.sub(r'\blabel_[A-Za-z0-9_]+',lambda m:m[0]+'_StockFallback',stock)
 start='''/* PLSKEEP original generated prologue fallback for specialized guard failure */
s_sub_u32 s0, s0, 16
s_subb_u32 s1, s1, 0
s_load_dwordx2 s[2:3], s[0:1], 0
s_load_dwordx8 s[4:11], s[0:1], 8
s_load_dword s12, s[0:1], 40
s_waitcnt lgkmcnt(0)
s_branch label_Preload_Offset_Start_StockFallback
'''
 i=s.index('label_specfirst_invalid:')+len('label_specfirst_invalid:')
 s=s[:i]+'\n'+start+s[i:]
 # No fallthrough from the earlier generated kernel-end paths.
 return s+'\n'+aliases(parent[:a])+stock

if __name__=='__main__':
 rows=json.loads((W/'specs/frozen-manifest.json').read_text());audit=[]
 if os.environ.get('SHAPES'):rows=[r for r in rows if r['shape'] in os.environ['SHAPES'].split(',')]
 for r in rows:
  if r['shape'] in ['32_1280_4096','32_1280_8192']:
   r['path_rows']=[q for q in r['path_rows'] if q['label']!='lds_read_prefetch']
  parent_ring=inherit(native((W/next(v['frozen_path'] for v in r['variants'] if v['label']=='ring_step')).read_text()),r)
  genname=f'm{r["M"]}n{r["N"]}k{r["K"]}-miav1'
  native_parent=(W/'kernels/generated'/genname/'kernel.s').read_text()
  base_label='tuned' if r['shape'] in ['32_1280_4096','32_1280_8192'] else 'base'
  import copy
  bv=next(x for x in r['variants'] if x['label']==base_label);nv=copy.deepcopy(bv);nv['label']='miarchvgpr_generated'
  p=W/'kernels'/f'{r["shape"]}-miarchvgpr_generated.s';p.write_text(native_parent)
  parts=nv['spec'].split(':');parts[0]='miarchvgpr_generated=plain';parts[1]='/workspace/'+str(p.relative_to(W));nv['spec']=':'.join(parts)
  nv['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();r['variants'].append(nv)
  ix=next(i for i,q in enumerate(r['path_rows']) if q['label']=='specialized_generated')
  r['path_rows'].insert(ix,dict(label=nv['label'],description='MIArchVgpr: enable the existing Solution accumulator parameter in the generated parent; replacement loops inherit this mode',produced_by='generated (TensileLite)',kernel_path=str(p.relative_to(W))))
  if r['shape']=='32_1280_4096':
   for new,base,desc in [('onewave_store_hint','no_entry_allcu','output-store-hint: choose plain NonTemporalD after the generated one-wave tile'),('partial_lds_wait','no_entry_register_weights','lds-read-interleave: wait only for the current MFMA operands; native PLR1 read placement remains')]:
    av=copy.deepcopy(next(v for v in r['variants'] if v['label']==base));av['label']=new
    parts=av['spec'].split(':');parts[0]=new+'='+parts[0].split('=',1)[1];parts[1]='/workspace/kernels/'+r['shape']+'-'+new+'.s';av['spec']=':'.join(parts);r['variants'].append(av)
    ix=next(i for i,q in enumerate(r['path_rows']) if q['label']==base)+1
    r['path_rows'].insert(ix,dict(label=new,description=desc,produced_by='hand-patched assembly',kernel_path=parts[1].removeprefix('/workspace/')))
  for v in r['variants']:
   if v['label'] in ['prod','miarchvgpr_generated']:continue
   parent=inherit(native(rebuild.source((W/v['frozen_path']).read_text(),r['shape'],v['label'])),r);kind='generated NLL retained'
   if re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',parent):
    ow=(W/'kernels/generated/m4096n32k1280-onewave/kernel.s').read_text() if 'waves=1' in parent else None
    if ow:parent=one_wave(parent,ow)
    out=ring(parent,parent_ring,ow);kind='generated NLL transplanted; incremental store policy/trim only'
   else:
    generated_label='tuned' if r['shape'] in ['32_1280_4096','32_1280_8192'] else 'base'
    original_generated=(W/next(x['frozen_path'] for x in r['variants'] if x['label']==generated_label)).read_text()
    if v['label']=='specialized_generated':parent=generated_specialize(native_parent,r['M'],r['N'],r['K'])
    elif v['label']=='unroll_generated':parent=generated_unroll(generated_specialize(native_parent,r['M'],r['N'],r['K']),r['K'])
    out=specialized(parent,native_parent)
    if out!=parent:kind='generated NLL retained; original prologue fallback added'
   if re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',parent):
    if 'waves=1' in parent:
     ow=(W/'kernels/generated/m4096n32k1280-onewave/kernel.s').read_text();out=raw_stock(out,ow)
     kind+='; generated MT16x32 one-wave parent, prior hooks reapplied'
    else:out=raw_stock(out,native_parent)
   p=W/v['spec'].split(':')[1].removeprefix('/workspace/');p.write_text(out)
   v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest()
   audit.append(dict(shape=r['shape'],label=v['label'],method=kind,parent_sha256=v['parent_sha256'],sha256=v['sha256'],path=str(p.relative_to(W))))
 for r in rows:
  for v in r['variants']:
   if v['label']=='lds_read_prefetch':
    v['label']='removed_lds_read_prefetch_control';v['spec']=v['spec'].replace('lds_read_prefetch=','removed_lds_read_prefetch_control=',1)
    v['audit_control']=True
 rows=rebuild.manifest(rows)
 (W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'results/preservation-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
 print('PRESERVED',len(audit))
