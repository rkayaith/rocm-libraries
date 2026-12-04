# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib
W=Path('/workspace');R=Path('/prototypes/round7')
record={'environment_image':'sha256:df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784','hipblaslt_develop_revision':'e20e1a01de21200e6f926f13deddd8243dcd2d6c','hipblaslt_library_sha256':'5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd','aiter_revision':'78f416704fa989cc9db3765bcdccc10f89e8afb8','vllm_revision':'ef674770b017ce5e59f358e7472fc785aeb329c1','flydsl_version':'0.4.0','source_manifest_sha256':{'aiter':'87cc6eb4314861766ab2d7c15d837687c00dfdf31913167cdfeca31b3598f72d','vllm':'4f087956d58b1ae9d48fabb05d6b4f9765b61e0619dcf50428e2b2123c19dddc','benchmark':'fcc9dd549fcaccd338681ad8e4e28970f3a31366eea93dbb5b9cb3619ee361cf'},'input_records':{},'task_script_sha256':{}}
setup=Path('/prototypes/round7/SETUP.md').read_text()
import re
for label,key in [('AITER','aiter'),('vLLM','vllm'),('benchmark','benchmark')]:
 line=next(l for l in setup.splitlines() if l.startswith('| '+label+' |'))
 cells=[c.strip().strip('`') for c in line.strip('|').split('|')]
 record['source_manifest_sha256'][key]=cells[-1]
 if re.fullmatch('[0-9a-f]{40}',cells[1]):record[key+'_revision']=cells[1]
env=Path('/env/results/smoke/environment-audit.json')
if env.exists():record['environment_audit']=json.loads(env.read_text())
for f in ['retime48b/specs/manifest.json','retime48/specs/manifest.json','nt2048/specs/finals.json','hazsweep/kernels/r512/SHA256SUMS']:
 p=R/f;record['input_records'][f]={'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}
 if p.suffix=='.json':record['input_records'][f]['rows']=json.loads(p.read_text())
for p in (W/'patches').glob('*.py'):record['task_script_sha256'][p.name]=hashlib.sha256(p.read_bytes()).hexdigest()
(W/'results/provenance.json').write_text(json.dumps(record,indent=2)+'\n');print('PROVENANCE_RECORDED',flush=True)
