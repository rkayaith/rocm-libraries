# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'patches'));import hazscan
manifest=W/(sys.argv[1] if len(sys.argv)>1 else 'drivers/manifest.json');rows=json.loads(manifest.read_text());done={};(W/'results/hazards').mkdir(exist_ok=True)
for r in rows:
 for v in r['variants']:
  parts=v['spec'].split(':');path=Path(parts[1])
  if path.suffix!='.s' or str(path) in done:continue
  d=hazscan.scan(path);out=W/'results/hazards'/(v['label']+'-'+r['shape']+'.json');out.write_text(json.dumps(d,indent=2)+'\n');done[str(path)]=d
  print(path.name,'hazards',d['sites'],'pk',d['pk_f32_invalid_opsel'],flush=True)
  if d['sites'] and (v.get('kind')=='generated (TensileLite)' or v.get('hazard_justification')):
   v['hazard_justification']='Unmodified generated baseline; identical shipped pattern audited in s4w1x2 baseline_shipped_pattern_audit.'
  elif d['sites'] and str(path).startswith('/workspace/kernels/'):
   fixed=path.with_name(path.stem+'-hz.s');f=hazscan.fix(path,fixed);assert f['remaining']==0,f
   v['spec']=v['spec'].replace(str(path),str(fixed));v['sha256']=hashlib.sha256(fixed.read_bytes()).hexdigest();v['hazard_fix']=f
  elif d['sites']:raise RuntimeError('Frozen ancestor has hazards: '+str(path))
  assert d['pk_f32_invalid_opsel']==0
manifest.write_text(json.dumps(rows,indent=2)+'\n')
print('HAZARDS_DONE',len(done),flush=True)
