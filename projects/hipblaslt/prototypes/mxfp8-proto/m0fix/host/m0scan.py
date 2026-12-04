import json,re,sys,hashlib,glob,os,tempfile
from pathlib import Path
sys.path.insert(0,os.path.dirname(__file__)); import hazscan as hz
P=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7')
tempfile.tempdir=str(P/'m0fix/tmp'); os.makedirs(tempfile.tempdir,exist_ok=True)
seen={};rows=[]
for s in ['s4096b','s5120','m4096n128']:
  for mf in sorted((P/s/'man').glob('*.json')):
    try: m=json.loads(mf.read_text())
    except Exception: continue
    for v in m.get('variants',[]):
      c=v.get('code')
      if not c or not c.endswith('.s'): continue
      f=P/s/'k'/Path(c).name
      if not f.exists(): rows.append(dict(study=s,man=mf.name,label=v['label'],file=str(f),missing=True)); continue
      h=hashlib.sha256(f.read_bytes()).hexdigest()
      if h not in seen:
        sc=hz.scan(f)
        d=[x for x in sc['hits'] if 'm0-ldsdma' in x['need'] and re.match(r'buffer_load_dword\s',x['text'])]
        seen[h]=dict(n=len(d),waits=sorted({x.get('have',x.get('waits')) for x in d},key=str),ex=[x['text'] for x in d[:2]])
      rows.append(dict(study=s,man=mf.name,label=v['label'],file=str(f),sha=h,**seen[h]))
json.dump(rows,open(P/'m0fix/scan.json','w'),indent=1)
pos=[r for r in rows if r.get('n')]
print(len(rows),len(seen),'positive rows',len(pos),'positive files',len({r['sha'] for r in pos}))
for s in ['s4096b','s5120','m4096n128']:
  print(s, sorted({(r['man'],r['label']) for r in pos if r['study']==s}))
