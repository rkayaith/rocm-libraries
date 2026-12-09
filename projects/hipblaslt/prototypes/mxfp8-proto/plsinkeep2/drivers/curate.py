# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,shutil
W=Path(__file__).resolve().parents[1];D=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/plsinkeep2';D.mkdir(parents=True,exist_ok=True)
def cp(p):
 rel=p.relative_to(W);q=D/rel;q.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,q)
for n in ['METHOD.md','REPRODUCE.md','RESOURCES.md','STATUS.md']:cp(W/n)
for folder in ['drivers','specs','inputs','asmlab','patches']:
 for p in (W/folder).rglob('*'):
  if p.name in ['probe.json','probe-store.json']:continue
  if p.is_file() and '__pycache__' not in p.parts and p.suffix not in ['.pyc','.so','.o','.co','.hsaco'] and 'build' not in p.parts:cp(p)
rs=json.loads((W/'specs/manifest.json').read_text());needed=set()
for r in rs:
 for q in r['path_rows']:needed.add(W/q['kernel_path'])
 for v in r['variants']:
  if v.get('diagnostic_only'):needed.add(W/v['kernel_path'])
for p in list(needed):
 for d in p.parent.glob(p.stem+'.*'):
  if d.suffix=='.diff':needed.add(d)
 if p.suffix=='.s' and p.with_name(p.stem+'-diag.s').exists():needed.add(p.with_name(p.stem+'-diag.s'));needed.add(p.with_name(p.stem+'-diag.diff'))
for p in (W/'kernels').glob('srvw*'):needed.add(p)
for p in needed:
 if p.exists():cp(p)
keep={'static.json','probe-static.json','diagnostic-static.json','evidence.json','evidence-gate.json','evidence.log','default-identity.json','stop-audit.json','remap-generation.json','remap-hazards.json','remap.log','extra-remap-32_6144_25600.json','extra-remap-32_6144_25600.log','install.log','source-audit.json','environment-audit.json','generator-audit.log','gpu6-resource.json','full-ci-install-audit.json','rocm-python-ci-prefix-adapter.json','native-xcc8-map.json','native_xcc1-map.json','native_xcc4-map.json','native_xcc16-map.json','native_xcc32-map.json'}
for p in (W/'results').glob('*'):
 if not p.is_file():continue
 if p.name in keep or p.name.startswith(('extra-alpha2-','extra-relu-','extra-mt-parity-','mt-tuned-fused-')):cp(p)
 for r in rs:
  if p.name.startswith(r['id']+'-') and ('-std-r' in p.name or '-long-r' in p.name):cp(p)
for r in rs:
 for p in (W/'results/validation').glob(r['id']+'-*'):cp(p)
(D/'README.md').write_text('# plsinkeep2\n\nThree feature-preserving paired chains on MI355X physical GPU6. See [RESULTS.md](RESULTS.md), [results.json](results.json), [METHOD.md](METHOD.md) and [REPRODUCE.md](REPRODUCE.md). The final source manifest includes fully built paired removal probes.\n')
print('CURATED',D,sum(p.stat().st_size for p in D.rglob('*') if p.is_file()))
