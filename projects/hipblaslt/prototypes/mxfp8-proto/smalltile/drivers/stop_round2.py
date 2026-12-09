# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only idle task-owned containers; retain ownership and disk evidence."""
from pathlib import Path
import json,subprocess as sp,shutil,datetime
R=Path('/dev/shm/rkayaith-smalltile-20261209');out=[]
for kind in ['cpu','gpu3','gpu5','gpu6']:
 name='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-smalltile-'+kind
 rec=json.loads(sp.check_output(['docker','inspect',name]))[0]
 assert rec['Config']['Labels'].get('task')=='round8/smalltile'
 expected=R/('workspace' if kind=='cpu' else kind+'/workspace')
 assert str(expected) in [m['Source'] for m in rec['Mounts']]
 if rec['State']['Running']:
  processes=sp.check_output(['docker','top',name,'-eo','pid,args'],text=True).splitlines()[1:]
  processes=[p.split(None,1)[1] for p in processes]
  assert all(p.strip()=='sleep infinity' for p in processes),(name,processes)
  sp.check_call(['docker','stop','--time','15',name],stdout=sp.DEVNULL)
 final=json.loads(sp.check_output(['docker','inspect',name]))[0]
 assert not final['State']['Running']
 out.append(dict(name=name,id=rec['Id'],task_label=rec['Config']['Labels']['task'],workspace=str(expected),mounts=rec['Mounts'],running=False))
free=shutil.disk_usage('/').free;assert free>=50*2**30
p=R/'workspace/results/final-stop-audit.json';p.write_text(json.dumps(dict(time_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),root_free_bytes=free,authorized_followup_gpus=[3,5],containers=out),indent=2)+'\n');print('STOPPED',len(out),'FREE_GiB',free/2**30)
