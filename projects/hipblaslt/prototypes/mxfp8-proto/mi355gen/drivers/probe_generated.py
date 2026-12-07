# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Strict FP32 generated-kernel ABI probe only; no timing."""
from pathlib import Path
import json,os,subprocess,shutil
W=Path('/workspace');rows=json.loads((W/'results/generation.json').read_text());os.chdir(W)
for r in rows:
 if not r.get('source'):r['strict_probe']='not generated';continue
 assert shutil.disk_usage('/').free>=50*2**30
 m,n,k=r['M'],r['N'],r['K'];mt0,mt1,du=r['macro_tile'];tiles=((m+mt0-1)//mt0)*((n+mt1-1)//mt1);grid=tiles*r['split_k'];sk=f',sk={m}/{n}/{k}/{mt0}/{mt1}/{du}/0' if n!=512 else ''
 spec=f"generated=plain:/workspace/{r['source']}:{grid}:0x40010001:block={r['num_waves']*64},info0={1 if n==512 else 0}"+sk
 e=dict(os.environ,ASMLAB_T=str(n),ASMLAB_H1=str(k),ASMLAB_H2=str(m),RT_SLOTS='4',RT_REPEAT='1',RT_XROT='1');e.pop('RT_STRESS',None)
 cap='results/cap/generation-'+r['name']
 if not (W/cap/'caps').exists():
  with open(W/f"results/{r['name']}-capture.log",'w') as f:ret=subprocess.run(['bash','patches/capture.sh',cap,'hipbmm'],env=e,stdout=f,stderr=subprocess.STDOUT)
  if ret.returncode:r['strict_probe']='capture failed';continue
 out=f"results/{r['name']}-strict.json"
 with open(W/f"results/{r['name']}-strict.log",'w') as f:ret=subprocess.run(['python','patches/rt.py','check',cap,'--out',out,'--v',spec,'--quick'],env=e,stdout=f,stderr=subprocess.STDOUT)
 r.update(strict_probe_file=out,strict_probe_spec=spec,strict_probe_returncode=ret.returncode)
 if (W/out).exists():
  d=json.loads((W/out).read_text());r['strict_probe']=d.get('check',{}).get('generated',{});r['abi_bridge']=d.get('variants',{}).get('generated',{})
 else:r['strict_probe']='runner failed before result'
 (W/'results/generation.json').write_text(json.dumps(rows,indent=2)+'\n')
print('STRICT_PROBES_DONE',flush=True)
