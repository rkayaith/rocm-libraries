# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host-side task ownership verification, then full-slot GPU-5 validation."""
import json,subprocess as sp
from pathlib import Path
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-nt2048'
c=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert c['Config']['Labels']['task_root']==str(W)
assert next(m for m in c['Mounts'] if m['Destination']=='/workspace')['Source']==str(W)
(W/'results/container-audit.json').write_text(json.dumps(c,indent=2)+'\n')
sp.run(['python3',str(W/'patches/stores.py')],check=True)
rows=json.loads((W/'specs/manifest.json').read_text())
for r in rows:
 sh=r['shape'];tail=r['ours_spec'].split('=',1)[1].split(':'); args=['--v',r['ours_spec']]
 for policy in ['plain','nt','sc1']:
  t=tail.copy();t[1]=f'kernels/{sh}-{policy}.s';args+=['--v',policy+'='+':'.join(t)]
 env=['-e','RT_XROT=1','-e',f"RT_SLOTS={r['slots']}",'-e','RT_STRESS=300','-e','RT_BUS=98']
 for mode in ['check','neg']:
  tag=f'{mode}-{sh}'
  with open(W/f'results/{tag}.log','w') as log:
   cmd=['docker','exec',*env,C,'bash','patches/in.sh',sh,mode,f'results/{tag}.json',*args,'--no-real']
   p=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT);(W/'results/owned-validation-pid.txt').write_text(str(p.pid)+'\n');assert p.wait()==0,tag
  rr=json.loads((W/f'results/{tag}.json').read_text())
  if mode=='check':
   assert all(x['ok'] and x['deterministic'] and x['bitwise_equal_capture'] and x['stress_mismatches']==0 for x in rr['check'].values()),rr['check']
  else:assert all(not x['ok'] for x in rr['check'].values()),rr['check']
  print('VALIDATED',tag,'slots',rr['slots'],flush=True)
 files=[f'kernels/{sh}-{policy}.s' for policy in ['plain','nt','sc1']]
 with open(W/f'results/hazscan-{sh}.log','w') as log:
  sp.run(['docker','exec',C,'python3','patches/hazscan.py','scan',*files,'--json',f'results/hazscan-{sh}.json'],stdout=log,stderr=sp.STDOUT,check=True)
 hh=json.loads((W/f'results/hazscan-{sh}.json').read_text());assert all(x['sites']==0 and x['pk_f32_invalid_opsel']==0 for x in hh),hh
 print('HAZSCAN CLEAN',sh,flush=True)
print('ALL VALIDATION PASS',flush=True)
