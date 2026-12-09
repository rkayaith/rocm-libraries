# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import tempfile,shutil,subprocess as sp,json,hashlib,sys
W=Path(__file__).resolve().parents[1]
with tempfile.TemporaryDirectory(prefix='sepopt-rebuild-') as td:
 D=Path(td)
 for sub in ['drivers','inputs']:shutil.copytree(W/sub,D/sub,ignore=shutil.ignore_patterns('__pycache__'))
 for sub in ['results','specs','kernels']:(D/sub).mkdir()
 log=W/'results/regeneration.log'
 with log.open('w') as f:
  for script in ['prepare.py','static.py']:sp.run([sys.executable,str(D/'drivers'/script)],check=True,stdout=f,stderr=sp.STDOUT)
 checks=[]
 for r in json.loads((W/'specs/manifest.json').read_text()):
  for v in r['variants']:
   if v['label']=='prod':continue
   rel=v['spec'].split(':')[1].removeprefix('/workspace/');p=W/rel;q=D/rel
   checks.append(dict(shape=r['shape'],label=v['label'],sha256=hashlib.sha256(p.read_bytes()).hexdigest(),identical=p.read_bytes()==q.read_bytes()))
 assert all(q['identical'] for q in checks)
 (W/'results/regeneration.json').write_text(json.dumps(checks,indent=2)+'\n')
 print('EXACT_REGENERATION',len(checks))
