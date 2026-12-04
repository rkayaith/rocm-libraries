# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""GPU4-only guarded validation with recorded PIDs and independently retained invocation logs."""
import json,subprocess as sp,os,time,shutil
from pathlib import Path
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-r512fix'
c=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert c['Config']['Labels']['task_root']==str(W) and next(m for m in c['Mounts'] if m['Destination']=='/workspace')['Source']==str(W)
(W/'results/container-audit.json').write_text(json.dumps(c,indent=2)+'\n')
rows=json.loads((W/(os.environ.get('CHAIN_FILE','specs/chain.json') if os.environ.get('CHAIN_SWEEP') else os.environ.get('VALIDATION_FILE','specs/fixed.json'))).read_text())
if os.environ.get('FINAL_SWEEP'):
 fixed={r['original_spec']:r for r in rows}
 chain=json.loads((W/'specs/chain.json').read_text())
 rows=[]
 for original in json.loads((W/'specs/manifest.json').read_text()):
  match=next((r for r in chain if r.get('source')==original.get('source') and r['spec'].split(':')[2:]==original['spec'].split(':')[2:]),None)
  if match:
   r=dict(match,tag=original['tag'],spec=original['tag']+'='+match['spec'].split('=',1)[1],original_spec=original['spec'],original_sha256=original['sha256'])
  else:r=fixed.get(original['spec'],original)
  rows.append(r)
 (W/'specs/guard-final-selections.json').write_text(json.dumps(rows,indent=2)+'\n')
if os.environ.get('HAZARD_FINAL_SWEEP'):
 rows=[]
 for r in json.loads((W/'specs/hazard-finals.json').read_text()):
  rows.extend([r,dict(r,spec=r['frozen_spec'],tag='frozen',sha256=r['frozen_sha256'])])
groups={}
for r in rows:groups.setdefault(r['shape'],[]).append(r)
def passed(checks,mode,expected):
 if len(checks)!=expected:return False
 if mode=='negative':return all(not c['ok'] for c in checks.values())
 good=all(c['ok'] and c['deterministic'] and c.get('stress_launches')==300 and c.get('stress_mismatches')==0 for c in checks.values())
 if os.environ.get('HAZARD_FINAL_SWEEP'):good &= checks['fixed'].get('bitwise_equal_frozen',False)
 if os.environ.get('CHAIN_SWEEP'):good &= all(c.get('bitwise_equal_capture',False) for c in checks.values())
 return good
for sh,group in groups.items():
 for batch in range(0,len(group),12):
  free=shutil.disk_usage('/').free
  print('DISK_FREE_GIB',round(free/2**30,2),flush=True)
  if free<100*2**30:
   print('PAUSED_DISK_LT_100_GIB',flush=True);raise SystemExit(75)
  rr=group[batch:batch+12];T,K,M=sh.split('_');specargs=sum((['--v',r['spec']] for r in rr),[])
  modes=['tail','head','negative']
  for mode in modes:
   tag=('hazfinal-' if os.environ.get('HAZARD_FINAL_SWEEP') else '')+(os.environ.get('VALIDATION_PREFIX','chain-') if os.environ.get('CHAIN_SWEEP') else 'final-' if os.environ.get('FINAL_SWEEP') else 'fixed-v2-')+sh+f'-{batch}-{mode}';out=f'results/guard/{tag}.json'
   if (W/out).exists():
    try:
     prior=json.loads((W/out).read_text())
     if passed(prior['check'],mode,len(rr)) and all(prior['variants'][r['spec'].split('=',1)[0]].get('source_sha256')==r['sha256'] for r in rr):continue
    except (ValueError,KeyError):pass
   env=['-e','HIP_VISIBLE_DEVICES=0','-e','RT_BUS=88','-e','RT_XROT=1','-e','RT_REPEAT=20','-e','RT_STRESS=300']
   if mode!='negative':
    env+=['-e','RT_GUARD=X,SX,W,SW:0']
    if os.environ.get('HAZARD_FINAL_SWEEP'):env+=['-e','RT_BITWISE_BASE=fixed=frozen']
   if mode=='head':env+=['-e','RT_GUARD_HEAD=1']
   cmd=['docker','exec',*env,C,'bash','-c',f'export ASMLAB_T={T} ASMLAB_H1={K} ASMLAB_H2={M}; source asmlab/scripts/env.sh >/dev/null 2>&1; exec python3 patches/rt.py check results/cap/hipbmm-{sh} --out {out} --no-real '+(' --negative' if mode=='negative' else '')+' "$@"','validate',*specargs]
   with open(W/f'results/guard/{tag}.log','w') as log:
    p=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT);(W/'results/owned-validation-pid.txt').write_text(str(p.pid)+'\n');ret=p.wait()
   if ret:print('FAILED',tag,'exit',ret,flush=True);continue
   d=json.loads((W/out).read_text());checks=d['check']
   good=passed(checks,mode,len(rr))
   if not good:print('CHECK_FAILED',tag,checks,flush=True)
   else:print('PASS',tag,'kernels',len(rr),'bitwise',sum(x.get('bitwise_equal_capture',False) for x in checks.values()),flush=True)
print('VALIDATION_BATCH_FINISHED',flush=True)
