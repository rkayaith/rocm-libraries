# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read-only compact historical timing index for auditing numerical report claims."""
from pathlib import Path
import json,re,itertools,hashlib,shutil
W=Path('/workspace');R=Path('/prototypes/round7')
assert shutil.disk_usage('/').free>=100*2**30
scans={}
for fn in ['static-report.json','static-required.json']:
 for s in json.loads((W/'results'/fn).read_text())['scans']:
  for row in s['rows']:
   rec=row['record']
   if rec.startswith('/prototypes/round7/'):rec=rec[len('/prototypes/round7/'):]
   if ':' in rec:rec=rec.replace(':','/',1)
   scans[(rec,row['label'])]=s
out=[]
for root in sorted(R.iterdir()):
 if not root.is_dir() or root.name in ['r512fix','chaincap-a','chaincap-b','setup-smoke','env']:continue
 for p in sorted((root/'results').glob('*.json')):
  if p.stat().st_size>20*2**20:continue
  try:d=json.loads(p.read_text())
  except (ValueError,OSError):continue
  if not isinstance(d,dict) or not isinstance(d.get('timing'),dict):continue
  shape=d.get('descriptor_shape') or ([d['shape'][1],d['shape'][0],d['shape'][2]] if isinstance(d.get('shape'),list) else d.get('shape'))
  if all(k in d for k in ['m','n','k']):shape=[d['m'],d['n'],d['k']]
  if isinstance(shape,str):n,k,m=shape.split('_');shape=[int(m),int(n),int(k)]
  if not isinstance(shape,list):continue
  rec=str(p.relative_to(R));ts={}
  for label,t in d['timing'].items():
   if not isinstance(t,dict):continue
   value=t.get('median_us',t.get('us'))
   if not isinstance(value,(float,int)):continue
   ts[label]=value
  for label,value in ts.items():
   s=scans.get((rec,label))
   if not s:continue
   out.append(dict(record=rec,label=label,shape=shape,path=s['path'],sha256=s['sha256'],symbol=s['symbol'],sites=s['sites'],counts=s['counts'],us=value,deltas={k:value-v for k,v in ts.items() if k!=label}))
(W/'results/report-number-index.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
print('NUMBER_INDEX',len(out),flush=True)
