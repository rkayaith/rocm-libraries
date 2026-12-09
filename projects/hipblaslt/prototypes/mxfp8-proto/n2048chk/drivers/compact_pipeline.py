# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Select aligned compact scale bytes before issuing next-tile LDS reads."""
from pathlib import Path
import re,json,copy,hashlib,difflib
import native
W=native.W;sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def pipeline(s,N):
 a=s.index('/* PRELOOP start */') if N==2048 else 0
 b=s.index('label_SkipToEnd:') if N==2048 else s.index('label_R512_Lean:')
 body=s[a:b];sel='v219' if N==2048 else 'v198';removed=[]
 pat=rf'^s_waitcnt lgkmcnt\(0\)\nv_lshrrev_b32 v(18|19|196|197|220|221), {sel}, v\1\nv_and_b32 v\1, 255, v\1\ns_nop 2\n'
 def strip(m):removed.append(int(m[1]));return ''
 body=re.sub(pat,strip,body,flags=re.M);assert len(removed)==40,(N,len(removed))
 if N==512:
  pat=r'(^s_waitcnt vmcnt\([^\n]+lgkmcnt\(0\)[^\n]*// iter (\d+):[^\n]*\n)'
  def ins(m):j=int(m[2]);return m[1]+f'v_lshrrev_b32 v{18+j%2}, v198, v{18+j%2}\nv_lshrrev_b32 v{196+j%2}, v198, v{196+j%2}\n'
  body,n=re.subn(pat,ins,body,flags=re.M);assert n==19,n
  # Terminal tile's only remaining LDS frontier precedes both scale uses.
  pos=body.index('// tile 19 kh0');front=body.rfind('s_waitcnt lgkmcnt(0)',0,pos);end=body.index('\n',front)+1
  body=body[:end]+'v_lshrrev_b32 v19, v198, v19\nv_lshrrev_b32 v197, v198, v197\n'+body[end:]
 else:
  starts=[m.start() for m in re.finditer(r'^/\* K tile \d+ \*/',body,re.M)];starts.append(len(body))
  for j,(x,y) in reversed(list(enumerate(zip(starts,starts[1:])))):
   sec=body[x:y];front=re.search(r'^s_waitcnt[^\n]*lgkmcnt\(0\)[^\n]*\n',sec,re.M);assert front,(N,j);end=front.end()
   sec=sec[:end]+f'v_lshrrev_b32 v{18+j%2}, v219, v{18+j%2}\nv_lshrrev_b32 v{220+j%2}, v219, v{220+j%2}\n'+sec[end:];body=body[:x]+sec+body[y:]
 return s[:a]+body+s[b:]
if __name__=='__main__':
 r=json.loads((W/'specs/additive-manifest.json').read_text());out=[]
 for row in r:
  N=row['N'];names=['final_compact','final_compact_old_schedule'] if N==512 else [row['final'],'final_old_schedule','final_load_spread']
  rs=copy.deepcopy(row);rs['id']=f'finalchk2-scale{N}';rs['variants']=[copy.deepcopy(v) for v in row['variants'] if v['label'] in [row['final'],'previous_final','final_old_schedule','final_load_spread']];rs['variants'].insert(0,next(v for v in json.loads((W/f'specs/n{N}-manifest.json').read_text())[0]['variants'] if v['label']=='prod'))
  for n in names:
   v=copy.deepcopy(next(v for v in row['variants'] if v['label']==n));p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=pipeline(p.read_text(),N);name='pipeline_'+n;f=W/'kernels/audit'/f'{N}-{name}.s';f.write_text(s);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),s.splitlines(True))))
   v.update(label=name,spec=name+'='+v['spec'].split('=',1)[1].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(f.relative_to(W))),sha256=sha(f),audit_parent=str(p.relative_to(W)));rs['variants'].append(v)
  out.append(rs)
 (W/'specs/scale-manifest.json').write_text(json.dumps(out,indent=2)+'\n');print('COMPACT_PIPELINE_BUILT')
