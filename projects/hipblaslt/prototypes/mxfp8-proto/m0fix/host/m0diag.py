import json
from pathlib import Path
P=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7')
rows=json.load(open(P/'m0fix/scan.json'))
need={'s4096b':['att2'],'s5120':['att','pmc1'],'m4096n128':['a1','a2','a4','p1']}
for s,ms in need.items():
  pos={(r['man'],r['label']) for r in rows if r['study']==s and r.get('n')}
  for b in ms:
    mf=P/s/'man'/(b+'.json');m=json.loads(mf.read_text());n=0
    for v in m['variants']:
      if (mf.name,v['label']) in pos: v['original_code']=v['code'];v['code']='/workspace/m0fix/k/'+Path(v['code']).name;n+=1
    (P/s/'m0fix/man'/mf.name).write_text(json.dumps(m,indent=1));print(s,b,n)
for s in need:
  for f in ['att.sh','pmc.sh']:
    t=(P/s/'patches'/f).read_text().replace('/workspace/results/','/workspace/m0fix/results/').replace('$W/results/','$W/m0fix/results/')
    (P/s/'m0fix'/f).write_text(t)
