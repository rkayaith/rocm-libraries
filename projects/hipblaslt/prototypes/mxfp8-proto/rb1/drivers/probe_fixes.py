# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,subprocess,sys
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'patches'));import hazscan
rs=json.loads((W/'specs/manifest.json').read_text());out=[]
for r in rs:
 if r['M'] not in [1152,25600]:continue
 r['id']='fixprobe-'+r['shape'];r['variants']=r['variants'][:5] if r['M']==1152 else json.loads((W/'specs/n25600-manifest.json').read_text())[0]['variants'][:3]
 for v in r['variants']:
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');q=p.with_name(p.stem+'-hz.s')
  if q.exists():v['spec']=v['spec'].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(q.relative_to(W)));p=q
  if v['label']=='early_partial_only':
   q=W/'kernels/1152-early-alpha.s';q.write_text(p.read_text().replace('s_mov_b32 s62, s[sgprAlpha]                        // GW_End restores alpha from s62','s_mov_b32 s15, s[sgprAlpha] // port: branch GW_End restores alpha from s15'))
   h=q.with_name(q.stem+'-hz.s');hazscan.fix(q,h);v['spec']=v['spec'].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(h.relative_to(W)));p=h
  if v.get('sha256'):v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest()
 out.append(r)
(W/'specs/fix-probe.json').write_text(json.dumps(out,indent=2))
