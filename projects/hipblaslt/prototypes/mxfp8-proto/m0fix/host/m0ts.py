import json
from pathlib import Path
P=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7')
rows=json.load(open(P/'m0fix/scan.json'));out=[]
for s in ['s4096b','s5120','m4096n128']:
  pos={(r['man'],r['label']) for r in rows if r['study']==s and r.get('n')}
  for mf in sorted((P/s/'man').glob('ts*.json')):
    b=mf.stem; res=P/s/'results/ts'/(b+'.json')
    if not res.exists(): res=P/s/'results'/(b+'.json')
    m=json.loads(mf.read_text());n=0
    for v in m['variants']:
      if (mf.name,v['label']) in pos:
        v['original_code']=v['code'];v['code']='/workspace/m0fix/k/'+Path(v['code']).name;n+=1
    if not n: continue
    if not res.exists(): out.append((s,b,'NORESULT'));continue
    (P/s/'m0fix/man'/mf.name).write_text(json.dumps(m,indent=1))
    r=json.loads(res.read_text());x=next(iter(r.values()))
    mode='tstamp2' if s=='m4096n128' else 'tstamp'
    g='--graph' if 'period_p50_ns' in x else ''
    out.append((s,b,f'{mode} {g}'.strip()))
for o in out: print(*o)
open(P/'m0fix/tsbatches.txt','w').write(''.join(' '.join(o)+'\n' for o in out if o[2]!='NORESULT'))
