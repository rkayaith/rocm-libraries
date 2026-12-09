# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Independent CI LLVM assembly/hazard checks of every final reported custom row."""
from pathlib import Path
import json,hashlib,re,subprocess,os
import hazscan
W=Path(__file__).resolve().parents[1];out=[]
cache={q['sha256']:q for q in json.loads((W/'results/runtime-static.json').read_text())['rows']} if (W/'results/runtime-static.json').exists() else {}
for f in ['n512-manifest.json','n2048-manifest.json']:
 if os.environ.get('SCAN_MANIFEST') and f!=os.environ['SCAN_MANIFEST']:continue
 for r in json.loads((W/'specs'/f).read_text()):
  for v in r['variants']:
   if v['label']=='prod':continue
   p=W/v['spec'].split(':')[1].removeprefix('/workspace/');h=hashlib.sha256(p.read_bytes()).hexdigest();s=dict(cache[h]) if h in cache else hazscan.scan(p);s.update(shape=r['shape'],label=v['label'],sha256=h)
   assert h==v['sha256'] and s['sites']==0,(p,h,v['sha256'],s['sites']);out.append(s)
result=dict(compiler=subprocess.check_output(['/opt/rocm/llvm/bin/clang','--version'],text=True),rows=out)
(W/'results/runtime-static.json').write_text(json.dumps(result,indent=2)+'\n');print('RUNTIME_STATIC_PASS',len(out),flush=True)
