import json,re,sys,hashlib,os,tempfile,difflib
from pathlib import Path
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import hazscan as hz
P=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7')
tempfile.tempdir=str(P/'m0fix/tmp')
def scoped(h): return {k:v for k,v in h['need'].items() if k=='mfma-raw' or (k=='m0-ldsdma' and re.match(r'buffer_load_dword\s',h['text']))}
def fix(src,dst):
  dst.write_bytes(src.read_bytes());tot={}
  for it in range(8):
    hits=[h for h in hz.scan(dst)['hits'] if scoped(h)]
    if not hits: break
    adds={};mf=False
    for h in hits:
      n=scoped(h)
      if 'mfma-raw' in n:
        if mf: continue
        mf=True
      adds[h['line']]=max(adds.get(h['line'],0),max(n.values()))
      for k in n: tot[k]=tot.get(k,0)+1
    L=dst.read_text().splitlines(True);o=[]
    for i,l in enumerate(L,1):
      if i in adds: o.append(re.match(r'^\s*',l).group(0)+f's_nop {adds[i]-1} // m0fix: single-dword M0/LDS-DMA or MFMA/read wait\n')
      o.append(l)
    dst.write_text(''.join(o))
  after=hz.scan(dst); assert not [h for h in after['hits'] if scoped(h)]
  return tot,after['sites']
rows=json.load(open(P/'m0fix/scan.json'));done={};audit=[]
for r in rows:
  if not r.get('n'): continue
  s=r['study'];src=Path(r['file']);dst=P/s/'m0fix/k'/src.name;dst.parent.mkdir(parents=True,exist_ok=True)
  if str(src) in done: continue
  t,after=fix(src,dst);done[str(src)]=1
  (dst.with_suffix('.diff')).write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),'original/'+src.name,'fixed/'+src.name)))
  audit.append(dict(study=s,original=str(src),original_sha256=r['sha'],fixed=str(dst),fixed_sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),fixed_sites=t,remaining_out_of_scope=after))
json.dump(audit,open(P/'m0fix/fix-audit.json','w'),indent=1)
print(len(audit),sum(a['fixed_sites'].get('m0-ldsdma',0) for a in audit),sum(a['fixed_sites'].get('mfma-raw',0) for a in audit))
