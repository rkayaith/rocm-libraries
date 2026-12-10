"""Final-level schedule removals on exact repstep source bytes; unrelated math/store code retained."""
from pathlib import Path
import re,json,copy,hashlib,difflib
W=Path(__file__).resolve().parents[1]
def n128(s,ring):
 a=s.index('/* ===== m128c specialized fast path');b=s.index('s_nop 7 // MFMA results -> accvgpr reads',a);q=s[a:b]
 moved=[]
 for operand in ['A','B']:
  pat=r'/\* '+operand+r'3 \([^\n]*\n.*?s_addc_u32 s'+('81' if operand=='A' else '85')+r', s'+('81' if operand=='A' else '85')+r', 0\n'
  m=re.search(pat,q,re.S);assert m;moved.append(m[0]);q=q[:m.start()]+q[m.end():]
 # Three initial tiles retain entry-fill, with tile 3 issued during tile 1 (two tiles ahead).
 mf=list(re.finditer(r'^v_mfma[^\n]*\n',q,re.M));assert len(mf)==32
 for index,block in reversed(list(zip([8,10],moved))):q=q[:mf[index].end()]+block+q[mf[index].end():]
 q=q.replace('vmcnt(20) // K tile 0','vmcnt(12) // K tile 0').replace('vmcnt(16) // native next-half','vmcnt(8) // native next-half').replace('vmcnt(4) // native next-half','vmcnt(8) // native next-half')
 if ring==3:
  # Tile 3 reuses tile 0's consumed LDS stage. Scale panels follow the smaller ring.
  q=re.sub(r'(s_add_u32 m0, s5[89], )(101376|109440|103424|111488|107520)',lambda m:m[1]+str(int(m[2])-101376),q)
  q=re.sub(r'\bv11([2-5])\b',lambda m:'v'+str(100+int(m[1])-2),q)
  q=re.sub(r'^v_add_u32 v10[0-3], 101376, v[2479]\n','',q,flags=re.M)
  q=q.replace('135168','101376').replace('137216','103424')
 s=s[:a]+q+s[b:]
 if ring==3:s=s.replace('140304','106512')
 return s

def large(s):
 # Remove the third early weight tile and move each weight refill one iteration later.
 a=s.index('/* W tile 2 ->');b=s.index('s_addc_u32 s97, s97, 0',a)+len('s_addc_u32 s97, s97, 0\n');early=s[a:b];s=s[:a]+s[b:]
 starts=list(re.finditer(r'/\* DTV iteration (\d+) \*/',s));end=s.index('/* ===== end DTV fast path',starts[-1].start());chunks=[];refills={}
 for i,m in enumerate(starts):
  z=s[m.start():(starts[i+1].start() if i+1<len(starts) else end)];t=int(m[1]);lines=z.splitlines(True);first=[];second=[];kept=[];weight=None
  for l in lines:
   m2=re.search(r'/\* W tile (\d+) ->',l)
   if m2:weight=int(m2[1]);first.append(l);continue
   if 'PLSKEEP_GR W' in l:
    (first if len(first)<5 else second).append(l);continue
   if weight is not None and re.match(r's_add(?:c)?_u32 s9[67], s9[67], (4096|0)',l):second.append(l);continue
   kept.append(l)
  if weight is not None:refills[weight]=(first,second)
  chunks.append(''.join(kept))
 refills[2]=([l for l in early.splitlines(True) if 'W tile' in l or ('buffer_load' in l and 'offset:2048' not in l and 'offset:3072' not in l)], [l for l in early.splitlines(True) if ('buffer_load' in l and ('offset:2048' in l or 'offset:3072' in l)) or l.startswith('s_add')])
 for t,z in enumerate(chunks):
  if t+2 in refills:
   first,second=refills[t+2];pos=z.index('\n',z.index('s_barrier'))+1;z=z[:pos]+''.join(first)+z[pos:]
   mf=list(re.finditer(r'^v_mfma[^\n]*\n',z,re.M));assert len(mf)==8
   pos=mf[4].start();z=z[:pos]+''.join(second)+z[pos:]
  # Weight operand registers and their refill destination share the three-buffer mapping.
  lines=[]
  for l in z.splitlines(True):
   m2=re.search(r'PLSKEEP_GR W (\d+)',l)
   if m2:
    tile=int(m2[1]);l=re.sub(r'v\[(\d+):(\d+)\]',lambda m:'v['+str(96+tile%3*32+(int(m[1])-96)%32)+':'+str(96+tile%3*32+(int(m[2])-96)%32)+']',l)
   elif l.startswith('v_mfma'):
    l=re.sub(r'v\[(\d+):(\d+)\]',lambda m:'v['+str(96+t%3*32+(int(m[1])-96)%32)+':'+str(96+t%3*32+(int(m[2])-96)%32)+']' if int(m[1])>=96 else m[0],l)
   l=re.sub(r'(/\* W tile (\d+) -> VGPR buffer )\d+',lambda m:m[1]+str(int(m[2])%3),l);lines.append(l)
  chunks[t]=''.join(lines)
 s=s[:starts[0].start()]+''.join(chunks)+s[end:]
 # Recompute exact own-wave outstanding-load counts for unchanged activation/weight consumption.
 a=s.index('/* W tile 0');b=s.index('/* ===== end DTV fast path');q=s[a:b];n=0;last={};out=[]
 for l in q.splitlines(True):
  if l.startswith('buffer_load'):
   n+=1;m=re.search(r'PLSKEEP_GR ([WB]) (\d+)',l)
   if m:last[(m[1],int(m[2]))]=n
  m=re.search(r's_waitcnt vmcnt\((\d+)\) // tile (\d+) (activations|weights)',l)
  if m:
   tile=int(m[2]);ty='B' if m[3]=='activations' else 'W';count=n-last[(ty,tile)]
   if ty=='W' and tile>=2:count=max(0,count-2)
   l=l.replace('vmcnt('+m[1]+')','vmcnt('+str(count)+')')
  out.append(l)
 return s[:a]+''.join(out)+s[b:]

for name,fun,labels in [('n128',n128,['no_ring_and_lookahead','no_extra_lookahead']),('n25600',large,['no_weight_lookahead'])]:
 parent=W/'inputs/repstep-v1' if name=='n128' and (W/'inputs/repstep-v1/manifest-n128.json').exists() else W
 r=copy.deepcopy(json.loads((parent/('manifest-n128.json' if parent!=W else 'specs/manifest-'+name+'.json')).read_text())[0]);r['id']='repstep-removal-'+r['shape'];r['orders']=3
 final=next(v for v in r['variants'] if v['label']==r['final']);r['variants']=[next(v for v in r['variants'] if v['label']=='prod'),final];r['path_rows']=[q for q in r['path_rows'] if q['label'] in ['prod',r['final']]]
 src=parent/final['spec'].split(':')[1].removeprefix('/workspace/');s=src.read_text()
 for i,label in enumerate(labels):
  t=fun(s,3 if i==0 else 4) if name=='n128' else fun(s);dest=W/'kernels'/(r['shape']+'-'+label+'.s');dest.write_text(t)
  v=copy.deepcopy(final);v['label']=label;v['spec']=v['spec'].replace(r['final']+'=',label+'=',1).replace(v['spec'].split(':')[1],'/workspace/'+str(dest.relative_to(W)));v['sha256']=hashlib.sha256(dest.read_bytes()).hexdigest();r['variants'].append(v)
  (W/'diffs'/(dest.stem+'.diff')).write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile='2e597a54/'+str(src.relative_to(W)),tofile=str(dest.relative_to(W)))))
 (W/'specs'/('manifest-removal-'+name+'.json')).write_text(json.dumps([r],indent=2)+'\n')
print('REMOVAL_PROBES_BUILT')
