# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Finalize source comment headers and use the smaller FlyDSL scale footprint for slot sizing."""
from pathlib import Path
import json,math,hashlib,difflib
W=Path(__file__).resolve().parents[1]
for p in (W/'kernels').glob('*.s'):
 s=p.read_text()
 if not s.startswith('// Copyright Advanced Micro Devices'):p.write_text('// Copyright Advanced Micro Devices, Inc., or its affiliates.\n// SPDX-License-Identifier: MIT\n'+s)
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for gpu in [5,7]:
 p=W/'specs'/f'manifest-gpu{gpu}.json';ms=json.loads(p.read_text())
 for m in ms:
  M,N,K=(m[k] for k in ['M','N','K']);b=(N*K+M*K)+(N*K//32+M*K//1024);m['slots']=min(96,max(4,math.ceil(400*2**20/b)))
  for v in m['variants']:
   if v['label']!='prod':v['sha256']=sha(W/Path(v['spec'].split(':')[1]).relative_to('/workspace'))
 p.write_text(json.dumps(ms,indent=2)+'\n')
for fn in ['generation-accepted.json','static-gate.json']:
 p=W/'results'/fn
 if not p.exists():continue
 rows=json.loads(p.read_text())
 for r in rows:
  if 'afc' in r:r['source_sha256']=sha(W/'kernels'/f"{r['id']}-afc{r['afc']}.s")
  else:
   for afc in [1,0,2]:r['source_sha256'][str(afc)]=sha(W/'kernels'/f"{r['id']}-afc{afc}.s")
 p.write_text(json.dumps(rows,indent=2)+'\n')
for p in (W/'kernels').glob('*-afc1.s'):
 for mode,name in [(0,'inline'),(2,'none')]:
  q=p.with_name(p.name.replace('-afc1.s',f'-afc{mode}.s'));d=W/'diffs'/p.name.replace('-afc1.s',f'-{name}-final.diff');d.write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),q.read_text().splitlines(True),fromfile=str(p),tofile=str(q))))
print('FINALIZED_SOURCES')
