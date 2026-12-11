# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Regenerate both PLSIN modes at every hack commit that can produce a row."""
from pathlib import Path
import subprocess as sp,os,json,concurrent.futures
W=Path(__file__).resolve().parents[1];R=W/'checkout'
chain=json.loads((W/'specs/chain.json').read_text());final={(q['label'],q['mode']):q['kernel_sha256'] for q in json.loads((W/'results/generation.json').read_text())}
commits=[l.split(' ',1) for l in sp.check_output(['git','log','--reverse','--format=%H %s','0dc576dd..HEAD'],cwd=R,text=True).splitlines()];targets=[];opts=set()
for sha,subj in commits:
 if subj.startswith(('mxopt common:','mxopt results ')):continue
 if not subj.startswith('mxopt fix:'):opts.add(subj.split()[1].removesuffix(':'))
 limit=0
 for q in chain:
  if q['opt'] and q['opt'].split('.')[0] not in opts:break
  limit+=1
 targets.append(dict(sha=sha,subject=subj,limit=limit,opts=sorted(opts)))
def run(t):
 sha=t['sha'];folder='prefix-trees/'+sha[:10];p=sp.run(['python3',str(W/'drivers/snapshot.py'),sha,folder],capture_output=True,text=True);assert not p.returncode,p.stderr
 env=dict(os.environ,CONV_ROOT=str(W/folder),CONV_ROW_LIMIT=str(t['limit']),CONV_OUT='prefix-kernels/'+sha[:10],CONV_RECORD='prefix-'+sha[:10]+'.json')
 with (W/f'prefix-{sha[:10]}.log').open('w') as log:p=sp.run(['python3',str(W/'drivers/generate.py')],env=env,stdout=log,stderr=sp.STDOUT)
 output=W/'results'/env['CONV_RECORD'];rows=json.loads(output.read_text()) if output.exists() else [];ok=not p.returncode and len(rows)==2*t['limit'] and all(final[q['label'],q['mode']]==q['kernel_sha256'] for q in rows)
 env.update(CONV_ALLOWED=','.join(t['opts']),CONV_ACCEPTED_RECORD='prefix-accepted-'+sha[:10]+'.json',CONV_ACCEPTED_OUT='prefix-accepted-kernels/'+sha[:10])
 with (W/f'prefix-accepted-{sha[:10]}.log').open('w') as log:a=sp.run(['python3',str(W/'drivers/accepted.py')],env=env,stdout=log,stderr=sp.STDOUT)
 ar=W/'results'/env['CONV_ACCEPTED_RECORD'];accepted=json.loads(ar.read_text()) if ar.exists() else [];ok=ok and not a.returncode and all(q['match'] for q in accepted)
 r=dict(t,returncode=p.returncode,accepted_returncode=a.returncode,kernels=len(rows),accepted_kernels=len(accepted),match=ok);print(json.dumps(r),flush=True);return r
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as ex:records=list(ex.map(run,targets))
(W/'results/prefix-summary.json').write_text(json.dumps(records,indent=2)+'\n');assert all(q['match'] for q in records),records;print('PREFIX_PASS',sum(q['kernels'] for q in records),flush=True)
