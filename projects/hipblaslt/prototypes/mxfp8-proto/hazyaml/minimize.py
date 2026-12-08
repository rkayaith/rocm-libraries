# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Remove redundant YAML solution keys only when frontend build retains sites."""
from pathlib import Path
import json, subprocess, yaml, hashlib
w=Path('/workspace'); src=w/'source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile'
c=yaml.safe_load((w/'repro.yaml').read_text());records=[]
for key in ['SourceSwap','WorkAssignment','PrefetchLocalRead','ScheduleIterAlg','KernelLanguage','StaggerU','PrefetchGlobalRead','DirectToLds','TileProcessingStrategy']:
 candidate=yaml.safe_load(yaml.safe_dump(c));params=candidate['BenchmarkProblems'][0][1]
 found=False
 for group in ['BenchmarkCommonParameters','ForkParameters']:
  if group in params:
   before=len(params[group]);params[group]=[p for p in params[group] if key not in p]
   found|=len(params[group])!=before
   if not params[group]:del params[group]
 if not found:continue
 y=w/f'minimize-{key}.yaml';y.write_text(yaml.safe_dump(candidate,sort_keys=False))
 out=w/f'minimize-{key}';log=w/f'minimize-{key}.log'
 with log.open('w') as f:r=subprocess.run(['python',str(src),str(y),str(out),'--gpu-targets','gfx950','--build-only'],stdout=f,stderr=subprocess.STDOUT)
 files=list(out.rglob('*.s'));sites=0
 for p in files:
  lines=p.read_text().splitlines()
  for i,l in enumerate(lines):
   if 'v_perm_b32' in l and 'start-parity byte fix-up' in l:
    j=i+1
    while j<len(lines) and (not lines[j].strip() or lines[j].lstrip().startswith('//')):j+=1
    sites+=j<len(lines) and lines[j].lstrip().startswith('v_mfma_scale_f32_16x16x128_f8f6f4')
 keep=r.returncode==0 and sites>0
 records.append(dict(removed=key,exit_code=r.returncode,asm_files=len(files),sites=sites,accepted=keep))
 print(records[-1],flush=True)
 if keep:c=candidate
 (w/'minimization.json').write_text(json.dumps(records,indent=2)+'\n')
(w/'repro.yaml').write_text('# Copyright Advanced Micro Devices, Inc., or its affiliates.\n# SPDX-License-Identifier: MIT\n'+yaml.safe_dump(c,sort_keys=False))
print('MINIMIZATION_DONE',flush=True)
