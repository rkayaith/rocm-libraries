# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build FINAL-level additive controls and exact previous endpoints."""
from pathlib import Path
import json,copy,re,hashlib,difflib
import native
W=native.W
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()

def cohorts(sec):
 ls=sec.splitlines();out=[];blocks=[];i=0;mf=0
 while i<len(ls):
  l=ls[i]
  isw=l.startswith('buffer_load') and '// W(' in l
  isb=l.startswith(('s_add_u32 m0','s_mov_b32 m0')) and i+2<len(ls) and ls[i+1].startswith('s_nop') and ls[i+2].startswith('buffer_load') and any(x in ls[i+2] for x in ['// B(','// MXSA(','// MXSB('])
  if isw or isb:
   n=1 if isw else 3;b=ls[i:i+n];i+=n
   while i<len(ls) and ls[i].startswith(('s_add_u32 s','s_addc_u32 s','s_sub_u32 s')) and not ls[i].startswith('s_add_u32 s98'):
    b.append(ls[i]);i+=1
   blocks.append((mf,b));continue
  out.append(l)
  if l.startswith('v_mfma'):mf+=1
  i+=1
 return out,blocks

def old_schedule(s,old,N):
 pat=r'^/\* K tile \d+ \*/' if N==2048 else r'^s_waitcnt vmcnt\([^\n]+// iter \d+:'
 a=s.index('/* PRELOOP start */') if N==2048 else 0
 starts=[m.start()+a for m in re.finditer(pat,s[a:],re.M)]
 ostart=[m.start() for m in re.finditer(pat,old,re.M)]
 if N==512:
  starts.append(s.rfind('s_waitcnt lgkmcnt(0)',starts[-1],s.index('// tile 19 kh0')))
  ostart.append(old.rfind('s_waitcnt lgkmcnt(0)',ostart[-1],old.index('// tile 19 kh0')))
 assert len(starts)>=19 and len(ostart)>=19,(N,len(starts),len(ostart))
 for j in reversed(range(19)):
  x,y=starts[j],starts[j+1];ox,oy=ostart[j],ostart[j+1]
  keep,bs=cohorts(s[x:y]);_,ob=cohorts(old[ox:oy]);assert len(bs)==len(ob),(N,j,len(bs),len(ob))
  pre=sum(pos==0 for pos,_ in ob)-sum(pos==0 for pos,_ in bs)
  for i,l in enumerate(keep):
   if l.startswith('s_waitcnt vmcnt') and '// W(' in l:
    m=re.search(r'vmcnt\((\d+)\)',l);keep[i]=l.replace(m[0],f'vmcnt({int(m[1])+pre})')
  out=[];k=0;mf=0
  for l in keep:
   if l.startswith('ds_read') and k<len(bs) and ob[k][0]==0:
    while k<len(bs) and ob[k][0]==0:out+=bs[k][1];k+=1
   out.append(l)
   if l.startswith('v_mfma'):
    mf+=1
    while k<len(bs) and ob[k][0]==mf:out+=bs[k][1];k+=1
  assert k==len(bs),(N,j,k,len(bs))
  s=s[:x]+'\n'.join(out)+'\n'+s[y:]
 return s

def narrow(s):
 # Residual lean width reduction on the final's fused whole-line store.
 def f(m):
  a,b,rest=int(m[1]),int(m[2]),m[3];assert b-a==3
  off=re.search(r'offset:(\d+)',rest);assert off
  r2=rest.replace(off[0],f'offset:{int(off[1])+8}')
  return f'buffer_store_dwordx2 v[{a}:{a+1}]{rest}\nbuffer_store_dwordx2 v[{a+2}:{b}]{r2}'
 a=s.index('/* PLSKEEP fused terminal tile');b=s.index('s_endpgm',a)
 sec=s[a:b];sec,n=re.subn(r'^buffer_store_dwordx4 v\[(\d+):(\d+)\](.*)$',f,sec,flags=re.M);assert n==6
 return s[:a]+sec+s[b:]

def build():
 allrows=[]
 for N in [512,2048]:
  r=copy.deepcopy(json.loads((W/f'specs/n{N}-manifest.json').read_text())[0]);prod=next(v for v in r['variants'] if v['label']=='prod');r['variants']=[v for v in r['variants'] if v['label']==r['final']];r.pop('bitwise_pairs',None)
  parent=r['variants'][0];final=W/parent['spec'].split(':')[1].removeprefix('/workspace/');s=final.read_text();previous=next((W/'kernels/previous').glob(f'{N}_*.s'))
  def add(n,t,mode=None):
   p=W/'kernels/audit'/f'{N}-{n}.s';p.write_text(t);p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(final.relative_to(W)),tofile=str(p.relative_to(W)))))
   v=copy.deepcopy(parent);v.update(label=n,spec=n+'='+parent['spec'].split('=',1)[1].replace('/workspace/'+str(final.relative_to(W)),'/workspace/'+str(p.relative_to(W))),sha256=sha(p),audit_parent=str(final.relative_to(W)))
   if mode:v['spec']=v['spec'].replace('=pc:','=p:').replace('=p:',f'={mode}:')
   r['variants'].append(v)
  old=previous.read_text();schedule=old_schedule(s,old,N)
  add('final_old_schedule',schedule)
  if N==512:
   compact=(W/'kernels/audit/512-compact-reapply.s').read_text();add('final_compact',compact,'pc');add('final_compact_old_schedule',old_schedule(compact,old,N),'pc')
   add('final_plr',s);add('final_aligned',s)
  else:
   add('final_plr',s);add('final_direct',s);add('final_lean',narrow(s));spread=native.spread2048(s,1);add('final_load_spread',spread);add('final_lean_load_spread',narrow(spread));add('final_lean_old_schedule',narrow(schedule))
  v=copy.deepcopy(parent);v.update(label='previous_final',spec='previous_final='+parent['spec'].split('=',1)[1].replace('/workspace/'+str(final.relative_to(W)),'/workspace/'+str(previous.relative_to(W))),sha256=sha(previous),audit_parent=str(previous.relative_to(W)))
  if N==512:v['spec']=v['spec'].replace('=p:','=pc:')
  r['variants'].append(v);r['variants'].insert(0,prod);r['id']=f'finalchk2-audit{N}';r['path_rows']=[]
  r['sustained_required']=N==2048
  for v in r['variants']:v['sha256']=sha(W/v['spec'].split(':')[1].removeprefix('/workspace/'))
  allrows.append(r)
 (W/'specs/additive-manifest.json').write_text(json.dumps(allrows,indent=2)+'\n')
 print('FINAL_ADDITIVE_BUILT',[(r['N'],len(r['variants'])) for r in allrows])
if __name__=='__main__':build()
