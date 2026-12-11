# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Regenerate the available chain prefix at every touched owning hack commit."""
from pathlib import Path
import subprocess as sp,os,json,concurrent.futures,hashlib
W=Path(__file__).resolve().parents[1];R=W/'checkout';PYTHON='/tmp/tl-venv/bin/python'
def git(*a):return sp.check_output(['git',*a],cwd=R,text=True).strip()
chain=json.loads((W/'specs/chain-draft.json').read_text())
changed=git('diff','--name-only','mxopt-v4','HEAD').splitlines()
mods={Path(n).stem for n in changed if '/Components/Subtile/mxopt/' in n and Path(n).stem not in ('common','__init__')}
commits=[x.split(' ',1) for x in git('log','--reverse','--format=%H %s','0dc576dd..HEAD').splitlines()]
opts=set();targets=[]
for sha,subj in commits:
 if not subj.startswith('mxopt ') or subj.startswith(('mxopt common:','mxopt fix:','mxopt results ')):continue
 opt=subj.split()[1].removesuffix(':');opts.add(opt)
 if opt.lower().replace('-','_') not in mods:continue
 limit=0
 for q in chain:
  if not {x.split('.')[0] for x in q['mxopts']}<=opts:break
  limit+=1
 targets.append(dict(sha=sha,subject=subj,opt=opt,limit=limit,allowed=sorted(opts)))
(W/'verification/prefix-source').mkdir(parents=True,exist_ok=True)
def run(t):
 short=t['sha'][:10];root=W/'verification/prefix-source'/short;root.mkdir(exist_ok=True)
 archive=W/'verification'/('prefix-'+short+'.tar')
 with archive.open('wb') as f:sp.run(['git','archive',t['sha'],'projects/hipblaslt/tensilelite'],cwd=R,stdout=f,check=True)
 sp.run(['tar','-xf',str(archive),'-C',str(root)],check=True);archive.unlink()
 output='verification/prefix-kernels/'+short;record='evidence/prefix-'+short+'.json'
 env=dict(os.environ,CONV_SOURCE_ROOT=str(root))
 with (W/'evidence'/('prefix-'+short+'.log')).open('w') as log:
  p=sp.run([PYTHON,str(W/'drivers/generate_chain.py'),'--last',str(t['limit']-1),'--output',output,'--record',record,'--no-manifest'],env=env,stdout=log,stderr=sp.STDOUT)
 rows=json.loads((W/record).read_text()) if (W/record).exists() else []
 mismatches=[]
 for q in rows:
  golden=W/os.environ.get('CONV_GOLDEN','generated-entry-overlap')/f"{q['label']}-plsin{q['mode']}.s"
  if q['sha256']!=hashlib.sha256(golden.read_bytes()).hexdigest():mismatches.append((q['label'],q['mode']))
 env.update(MXBASE_ROOT=str(root),MXBASE_RUN='prefix-accepted-'+short,CONV_ALLOWED=','.join(t['allowed']))
 with (W/'evidence'/('prefix-accepted-'+short+'.log')).open('w') as log:
  a=sp.run([PYTHON,str(W/'drivers/verify_accepted.py')],env=env,stdout=log,stderr=sp.STDOUT)
 accepted=W/'verification'/('prefix-accepted-'+short+'.json');ar=json.loads(accepted.read_text()) if accepted.exists() else []
 result=dict(t,returncode=p.returncode,accepted_returncode=a.returncode,kernels=len(rows),accepted_kernels=len(ar),mismatches=mismatches,pass_=p.returncode==0 and a.returncode==0 and len(rows)==2*t['limit'] and not mismatches and all(q['match'] for q in ar))
 print(json.dumps(result),flush=True);return result
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:records=list(pool.map(run,targets))
(W/'evidence/prefix-summary.json').write_text(json.dumps(records,indent=2)+'\n')
assert all(q['pass_'] for q in records),[(q['opt'],q['returncode'],q['accepted_returncode'],q['mismatches']) for q in records if not q['pass_']]
print('PREFIX_PASS',len(records),sum(q['kernels'] for q in records),flush=True)
