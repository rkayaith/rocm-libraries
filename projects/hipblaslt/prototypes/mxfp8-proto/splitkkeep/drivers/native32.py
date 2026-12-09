"""Retain native split-K operand prefetch, spread mapped refill atoms and align scales."""
import re
from native128 import regs

def atoms(block):
 if not 'buffer_load_' in block:return block,[]
 chunks=[];pos=0
 for m in re.finditer(r'^buffer_load_[^\n]*\n',block,re.M):chunks.append(block[pos:m.end()]);pos=m.end()
 chunks[-1]+=block[pos:]
 return '',chunks

def parts(lines,mf):
 use0=set().union(*(regs(x.split(',',1)[1]) for x in mf[:4]));use1=set().union(*(regs(x.split(',',1)[1]) for x in mf[4:]));r0=[];r1=[];sc=[]
 for l in lines:
  if 'MXSA' in l or 'MXSB' in l:sc.append(l)
  elif regs(l.split(',',1)[0])&use0:r0.append(l)
  else:r1.append(l)
 assert len(r0) in [4,8] and len(r1) in [4,8],(r0,r1)
 return r0,r1,sc

def aligned(sc):
 load=[];fix=[]
 for i,l in enumerate(sc):
  q=re.match(r'ds_read_b32 (v\d+), (v\d+) offset:(\d+)',l);assert q,l
  dest,addr,off=q.groups();raw=224+2*i;byte=228+i;al=230+i
  load += [f'v_and_b32 v{byte}, 3, {addr}\n',f'v_and_b32 v{al}, 0xfffffffc, {addr}\n',f'ds_read_b64 v[{raw}:{raw+1}], v{al} offset:{off} // native aligned {"MXSA" if i==0 else "MXSB"} group\n']
  fix += [f'v_alignbyte_b32 {dest}, v{raw+1}, v{raw}, v{byte} // retain exact source scale byte window\n']
 return load,fix

def transform(s):
 marker=re.search(r'/\* ===== m32b specialized fast path',s) or re.search(r'/\* ===== pipeline hack:',s)
 if not marker:return s,dict(changed=False)
 a=marker.start();dynamic='pipeline hack:' in marker[0]
 b=s.index('/* ===== end pipeline hack ===== */',a)+len('/* ===== end pipeline hack ===== */') if dynamic else s.index('label_SP_Generic:',a)
 region=s[a:b];orig=region
 # Explicit full-body unroll has a fixed entry before the original rolled body.
 unroll=re.search(r'^label_(?:UNB|FIX)[A-Za-z0-9_]*Rolled:',region,re.M)
 if unroll:b=a+unroll.start();region=s[a:b];orig=region;dynamic=False
 # v208–214 preserve the original prologue's v1–v7 for reduction.
 # v224–239 are only live later, when the generated peer reload begins.
 assert not any(regs(line)&set(range(224,240)) for line in region.splitlines()), 'native prefetch scratch overlaps active original loop'
 mfs=list(re.finditer(r'^v_mfma[^\n]*\n',region,re.M));assert len(mfs)%8==0
 if not mfs:return s,dict(changed=False)
 groups=[];last=0
 for k in range(0,len(mfs),8):
  m=mfs[k:k+8];mf=[x[0] for x in m];pre=region[last:m[0].start()];ds=list(re.finditer(r'^ds_read[^\n]*\n',pre,re.M));assert ds
  r0,r1,sc=parts([x[0] for x in ds],mf);loads,fix=aligned(sc)
  prefix=pre[:ds[0].start()];after=pre[ds[0].start():];after=re.sub(r'^ds_read[^\n]*\n|^s_waitcnt lgkmcnt\([^\n]*\n','',after,flags=re.M);extra,gr=atoms(after);prefix+=extra
  groups.append(dict(pre=prefix,r0=r0,r1=r1,sc=sc,loads=loads,fix=fix,mf=mf,gr=gr,between=[region[m[j].end():m[j+1].start()] for j in range(7)]));last=m[-1].end()
 tail=region[last:]
 if dynamic:
  head=groups[0]['pre'];pos=head.rfind('s_mov_b32 s96, 0');assert pos>=0;pos=head.index('\n',pos)+1;setup=''.join(re.findall(r'^v_add_u32 v10[0-5],[^\n]*\n',head,re.M));assert len(setup.splitlines()) in [4,6]
  groups[0]['pre']=head[:pos]+'s_waitcnt vmcnt(0) // native first half available\n'+setup+''.join(groups[0]['r0']+groups[0]['loads'])+head[pos:]
 out=[]
 for i,g in enumerate(groups):
  prefix=g['pre']
  if not dynamic and i>0:prefix=re.sub(r'^s_waitcnt vmcnt\([^\n]*\n|^s_waitcnt lgkmcnt\([^\n]*\n|^s_barrier[^\n]*\n','',prefix,flags=re.M)
  out.append(prefix)
  if i==0 and not dynamic:out.extend(g['r0']+g['loads'])
  out.append('s_waitcnt lgkmcnt(0) // native current half0 operands\n');out.extend(g['fix']);out.append('s_nop 1\n')
  for j,m in enumerate(g['mf']):
   if j==4:out.append('s_waitcnt lgkmcnt(0) // native current half1 operands\n')
   out.append(m)
   if j==0:out.extend(g['r1'])
   if j==1 and g['gr']:out.append('s_waitcnt lgkmcnt(0) // current stage consumed before mapped refill\n')
   for k,gr in enumerate(g['gr']):
    if j==min(3,1+k*3//len(g['gr'])):out.append(gr)
   if j<7:out.append(g['between'][j])
   if j==4:
    if dynamic:
     labels=re.findall(r'^(label_[A-Za-z0-9_]+):',g['pre'],re.M);label=labels[-1] if labels else ''
     final=label.endswith('_D2') if 'dtv32' not in orig else label.endswith('_D1')
     if not final:
      pitch=int(re.search(r's_add_u32 s96, s96, (\d+)',orig)[1]);total=int(re.search(r's_cmp_eq_u32 s96, (\d+)',orig)[1]);out+=['s_waitcnt vmcnt(0) // native next half available\n',f'v_mov_b32 v239, {total-pitch}\n','v_cmp_eq_u32 vcc, s96, v239\n']
      for n in range(6):out += [f'v_add_u32 v{232+n}, {pitch}, v{100+n}\n',f'v_add_u32 v238, {-total}, v{232+n}\n',f'v_cndmask_b32 v{232+n}, v{232+n}, v238, vcc\n']
      for l in g['r0']+g['loads']:out.append(re.sub(r'\bv10([0-5])\b',lambda m:'v'+str(232+int(m[1])),l))
    elif i+1<len(groups):
     ng=groups[i+1];count=re.findall(r's_waitcnt vmcnt\((\d+)\)',ng['pre'])[-1];out.append(f's_waitcnt vmcnt({count}) // native next half available\n');out.extend(ng['r0']+ng['loads'])
  out.append('/* splitkkeep: native PLR/SPREAD end tile */\n')
 region=''.join(out)+tail
 if dynamic:
  local=set(re.findall(r'^(label_[A-Za-z0-9_]+):',orig,re.M));backup=orig
  for label in sorted(local,key=len,reverse=True):backup=re.sub(r'\b'+label+r'\b',label+'_SKKOriginal',backup)
  region='s_cmp_eq_u32 s[sgprLoopCounterL], 5\ns_cbranch_scc0 label_SKKOriginalRing\n'+region+'\ns_branch label_SkipToEnd\nlabel_SKKOriginalRing:\n'+backup
 return s[:a]+region+s[b:],dict(changed=True,dynamic=dynamic,groups=len(groups),PLR=True,SPREAD=True,aligned_scales=True)
