"""Read-only originals; task-owned hazard-clean derivatives and historical launch manifests."""
import copy,difflib,hashlib,json,shutil,tempfile,re
from pathlib import Path
import hazscan as hz
W=Path('/workspace');P=Path('/prototypes/round7/s4096b');out=W/'fixed';out.mkdir(exist_ok=True)
assert shutil.disk_usage('/').free>=100*2**30
want={8:['f1p3csP','s_nop0'],9:['u_base','u_lds','u_a1','u_vacc','u_wnt'],10:['x0','x1','x2','x3','x5','x6'],11:['y0','y2','y3','y4','y5','y6']}
def scoped(h):
 return {k:v for k,v in h['need'].items() if k=='mfma-raw' or (k=='m0-ldsdma' and re.match(r'buffer_load_dword\s',h['text']))}
def fix_scoped(src,dst):
 dst.write_bytes(src.read_bytes());total={}
 for iteration in range(8):
  scan=hz.scan(dst);hits=[h for h in scan['hits'] if scoped(h)]
  if not hits:break
  adds={}
  mfma_seen=False
  for h in hits:
   needs=scoped(h)
   if any(k.startswith('mfma-') for k in needs):
    if mfma_seen:continue
    mfma_seen=True
   ln=h['line'];n=max(needs.values());adds[ln]=max(adds.get(ln,0),n)
   for k in needs:total[k]=total.get(k,0)+1
  lines=dst.read_text().splitlines(True);out=[]
  for ln,line in enumerate(lines,1):
   if ln in adds:
    n=adds[ln];indent=re.match(r'^\s*',line).group(0)
    out.append(f'{indent}s_nop {n-1} // s4096fix: MFMA/read or single-dword M0/LDS-DMA wait\n')
   out.append(line)
  dst.write_text(''.join(out))
 assert not [h for h in hz.scan(dst)['hits'] if scoped(h)]
 return dict(fixed_sites=total,iterations=iteration+1)
rows=[]
for batch,names in want.items():
 m=json.loads((P/f'man/t{batch}.json').read_text());m.update(gpu=7,pci_bus='f9');vs=[]
 for v in m['variants']:
  if v['label'] not in names:continue
  src=P/'k'/Path(v['code']).name;dst=out/src.name
  with tempfile.TemporaryDirectory(dir=out) as td:
   old=tempfile.tempdir;tempfile.tempdir=td
   try:before=hz.scan(src);fix=fix_scoped(src,dst);after=hz.scan(dst)
   finally:tempfile.tempdir=old
  assert not [h for h in after['hits'] if scoped(h)] and after['pk_f32_invalid_opsel']==0
  row=dict(batch=batch,label=v['label'],original=str(src),original_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),fixed=str(dst),fixed_sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),before=before,fix=fix,after=after,scoped_sites_after=0)
  rows.append(row);(out/(src.stem+'.diff')).write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile='original/'+src.name,tofile='fixed/'+src.name)))
  v.update(code=str(dst),original_code=str(src));vs.append(v)
  print(v['label'],before['counts'],fix['fixed_sites'],after['sites'],flush=True)
 m['variants']=vs+[dict(label='flydsl',capture='/prototypes/round7/s4096/results/cap/flydsl',backend='flydsl')]
 (W/f't{batch}.json').write_text(json.dumps(m,indent=2)+'\n')
(W/'results/hazard-audit.json').write_text(json.dumps(rows,indent=2)+'\n')
