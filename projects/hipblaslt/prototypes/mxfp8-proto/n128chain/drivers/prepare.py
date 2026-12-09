from pathlib import Path
import json,copy,hashlib,difflib
from native128 import transform
W=Path(__file__).resolve().parents[1];sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
rows=json.loads((W/'specs/frozen.json').read_text());aud=[]
r=rows[0]; r['id']='n128chain-128_5120_1152'; r['source_task']='splitkkeep'; r['source_commit']='4e29dba8bf2d2bf1af5f8f85ccf304c43aaddaa4'
for q in r['path_rows']:
 if q['label']=='prod':continue
 p=W/q['kernel_path'];s=(W/'inputs'/p.name).read_text()
 try:t,a=transform(s)
 except Exception as e:
  print('UNHANDLED',q['label'],type(e).__name__,str(e)[:500]);raise
 p.write_text(t)
 v=next(v for v in r['variants'] if v['label']==q['label']);v['sha256']=sha(p)
 aud.append(dict(label=q['label'],source_sha256=hashlib.sha256(s.encode()).hexdigest(),output_sha256=sha(p),**a))
 p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile='frozen/'+p.name,tofile=p.name)))
# Previous final must be in the same paired run set.
v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));p=W/'inputs'/(r['shape']+'-'+r['final']+'.s');dest=W/'kernels'/(r['shape']+'-previous_final.s');dest.write_bytes(p.read_bytes());v['label']='previous_final';z=v['spec'].split(':');z[0]='previous_final='+z[0].split('=')[1];z[1]='/workspace/'+str(dest.relative_to(W));v['spec']=':'.join(z);v['sha256']=sha(dest);r['variants'].append(v)
v=copy.deepcopy(r['variants'][-1]); v['label']='aligned_final'; v['spec']=v['spec'].replace('previous_final','aligned_final'); p=W/'kernels/128_5120_1152-aligned_final.s'; p.write_bytes((W/'inputs/128_5120_1152-aligned_final.s').read_bytes()); v['sha256']=sha(p); r['variants'].append(v)
r['variants']=[v for v in r['variants'] if v['label'] in {q['label'] for q in r['path_rows']}|{'previous_final','aligned_final'}]; r['removed_rows']=[]
r['path_rows']=[q for q in r['path_rows'] if q['label']!='m128b_rbi']
for q in r['path_rows']:
 if q['label']=='initm128_ring4':q['description'] += '; replaces generator aligned scale reads with hand b32 byte windows because aligned reads are slower here (+0.438 µs, n128chk)'
(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n');(W/'specs/preservation-audit.json').write_text(json.dumps(aud,indent=2)+'\n')
