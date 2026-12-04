import json
from pathlib import Path
P=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7')
rows=json.load(open(P/'m0fix/scan.json'));batches=[]
for s in ['s4096b','s5120','m4096n128']:
  pos={(r['man'],r['label']) for r in rows if r['study']==s and r.get('n')}
  for mf in sorted((P/s/'man').glob('*.json')):
    b=mf.stem
    if not (b.startswith('t') and not b.startswith('ts') or b.startswith('final') or b.startswith('chain')): continue
    if not (P/s/'results'/(b+'.json')).exists(): continue
    m=json.loads(mf.read_text()); n=0
    for v in m['variants']:
      if (mf.name,v['label']) in pos:
        name=Path(v['code']).name; assert (P/s/'m0fix/k'/name).exists(),name
        v['original_code']=v['code']; v['code']='/workspace/m0fix/k/'+name; n+=1
    if n:
      (P/s/'m0fix/man').mkdir(parents=True,exist_ok=True); (P/s/'m0fix/man'/mf.name).write_text(json.dumps(m,indent=1)); batches.append((s,b,n))
for x in batches: print(*x)
open(P/'m0fix/batches.txt','w').write(''.join(f'{s} {b}\n' for s,b,n in batches))
