import json,re,sys,os,tempfile,hashlib
from pathlib import Path
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import hazscan as hz
P=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7')
tempfile.tempdir=str(P/'m0fix/tmp')
files=json.load(open(P/'m0fix/m0shas.json'))
# also every manifest code path (full relative path), for ts/att/pmc manifests without run records
for s in ['s4096b','s5120','m4096n128']:
  for mf in (P/s/'man').glob('*.json'):
    try:m=json.loads(mf.read_text())
    except Exception:continue
    for v in m.get('variants',[]):
      c=v.get('code')
      if c and c.endswith('.s') and c.startswith('/workspace/'):
        f=P/s/c[len('/workspace/'):]
        if f.exists(): files.setdefault(hashlib.sha256(f.read_bytes()).hexdigest(),str(f.relative_to(P)))
res={}
for h,rel in files.items():
  f=P/rel
  sc=hz.scan(f); d=[x for x in sc['hits'] if 'm0-ldsdma' in x['need'] and re.match(r'buffer_load_dword\s',x['text'])]
  r=[x for x in sc['hits'] if 'mfma-raw' in x['need']]
  res[h]=dict(file=rel,m0dword=len(d),mfmaraw=len(r))
json.dump(res,open(P/'m0fix/scan2.json','w'),indent=1)
print(len(res),'scanned',sum(1 for v in res.values() if v['m0dword'] or v['mfmaraw']),'positive')
