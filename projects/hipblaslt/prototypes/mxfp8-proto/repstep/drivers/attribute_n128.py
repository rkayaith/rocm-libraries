"""Separate native PGR1 split reduction, ring depth, and global distance."""
from pathlib import Path
import re,json,copy,hashlib,difflib,shutil
from native128 import transform
W=Path(__file__).resolve().parents[1];mp=W/'specs/manifest-n128.json';snap=W/'inputs/repstep-eafad7f0'
if not snap.exists():
 snap.mkdir();shutil.copy2(mp,snap/'manifest-n128.json')
 for v in json.loads(mp.read_text())[0]['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');d=snap/p.relative_to(W);d.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,d)
r=copy.deepcopy(json.loads((snap/'manifest-n128.json').read_text())[0]);r['id']='repstep-attributed-128_5120_1152';raw=W/'inputs/n128raw'
def region(s):
 a=s.index('/* ===== t128 ring hack:');b=s.index('/* ===== end t128 ring hack ===== */',a)+len('/* ===== end t128 ring hack ===== */');return a,b
orig=(raw/'128_5120_1152-initm128_reduce.s').read_text();a,b=region(orig)
native=orig[:a]+orig[b:];native=native.replace('135168','81920')
# Restore the native LR-coordinate setup before the ring: it exists in the
# generated prologue. Only the new ring-coordinate correction is added here.
template=(raw/'128_5120_1152-initm128_lookahead2.s').read_text();ta,tb=region(template);q=template[ta:tb];q=q[:q.index('/* ===== earlyk: split-K exchange')]+ 's_branch label_SkipToEnd\n/* ===== end t128 ring hack ===== */'
q=q.replace('v_mov_b32 v102, 0 // earlyk: no early sum pending\n','')
x=q.index('/* fastpro l: LR offsets after the prologue global reads */');y=q.index('v_add_u32 v106, -3584, v15',x);z=q.index('s_mov_b32 s61, 0',y)
setup=q[y:z];q=q[:x]+q[z:];q=q.replace('s_mov_b32 s60, 0\n',setup+'s_mov_b32 s60, 0\n',1)
two=orig[:a]+q+orig[b:];two=two.replace('135168','101376')
one=q.replace('3p2i','3p1i');x=one.index('s_cmp_le_u32 s[sgprLoopCounterL], 1');y=one.index('label_R_PrologueDone:',x);one=one[:x]+one[y:]
one=one.replace('s_cmp_eq_u32 s[sgprLoopCounterL], 2\ns_cbranch_scc1 label_R_D2\n','').replace('s_sub_u32 s59, s[sgprLoopCounterL], 2','s_sub_u32 s59, s[sgprLoopCounterL], 1').replace('vmcnt(10)','vmcnt(0)').replace('s_branch label_R_D2','s_branch label_R_D1')
x=one.index('label_R_D2:');y=one.index('label_R_D1:',x);one=one[:x]+one[y:]
one=orig[:a]+one+orig[b:];one=one.replace('135168','101376')
one,_=transform(one);two,_=transform(two)
# Preserve native reduction as one row, then separate ring depth and distance.
newrows=[];newvars=[];built={};oldvars={v['label']:v for v in r['variants']};previous=None
for q in r['path_rows']:
 label=q['label'];v=copy.deepcopy(oldvars[label])
 if label=='prod':newrows.append(q);newvars.append(v);continue
 old=(snap/q['kernel_path']).read_text();s=old
 if label=='initm128_reduce':s=native;q['description']='last-arrival-splitk: replace the split-K reducer; native generated PGR1 one-tile-ahead loop, two LDS buffers, PLR1 and partial publication retained'
 if label=='initm128_parallel':
  # Add only parallel reload to the explicit two-ahead ring predecessor.
  oldreduce=(snap/next(z['kernel_path'] for z in r['path_rows'] if z['label']=='initm128_reduce')).read_text();end='/* ===== end t128 ring hack ===== */';x,y=region(s);tx,ty=region(two);s=s[:x]+two[tx:ty]+s[y:]
 def add(label,s,desc,origq):
  q=copy.deepcopy(origq);q.update(label=label,description=desc,kernel_path='kernels/128_5120_1152-'+label+'-attributed.s');p=W/q['kernel_path'];p.write_text(s)
  v=copy.deepcopy(oldvars[origq['label']]);parts=v['spec'].split(':');parts[0]=parts[0].replace(origq['label']+'=',label+'=',1);parts[1]='/workspace/'+q['kernel_path'];v.update(label=label,spec=':'.join(parts),sha256=hashlib.sha256(p.read_bytes()).hexdigest())
  newrows.append(q);newvars.append(v);built[label]=s
  before=built.get(newrows[-2]['label'],'') if len(newrows)>1 else ''
  (W/'diffs'/(p.stem+'.diff')).write_text(''.join(difflib.unified_diff(before.splitlines(True),s.splitlines(True),fromfile=newrows[-2]['label'] if len(newrows)>1 else 'parent',tofile=q['kernel_path'])))
 add(label,s,q['description'],q)
 if label=='initm128_reduce':
  add('initm128_ring3one',one,'lds-ring: three 33792-byte LDS stages with one-tile global distance; replace the loop while retaining native PLR1, spread load atoms and the preceding reducer',q)
  add('initm128_look2',two,'prefetch-lookahead: two K tiles ahead in the preceding three-stage ring; add the second initial request and retain the ring and reducer',q)
r['path_rows']=newrows;r['variants']=newvars
finalv=copy.deepcopy(next(v for v in newvars if v['label']==r['final']));oldpath='kernels/128_5120_1152-eafad7f0-final.s';(W/oldpath).write_bytes((snap/next(z['kernel_path'] for z in r['path_rows'] if z['label']==r['final']).replace('-attributed','-pruned')).read_bytes())
finalv['label']='old_final';parts=finalv['spec'].split(':');parts[0]=parts[0].replace(r['final']+'=','old_final=',1);parts[1]='/workspace/'+oldpath;finalv['spec']=':'.join(parts);finalv['sha256']=hashlib.sha256((W/oldpath).read_bytes()).hexdigest();r['variants'].append(finalv)
r['path_rows'][2]['description']='Chain base (streamk-grid): generated MT64x64x256, 4 waves, grid 144, four-way split K; PGR1 one tile ahead, two LDS buffers, PLR1, PostLoopStoreInNll=1'
mp.write_text(json.dumps([r],indent=2)+'\n');print('ATTRIBUTED',len(newrows))
