# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Curate exact current sources and evidence into the authorized repository path."""
from pathlib import Path
import json,shutil
W=Path(__file__).resolve().parents[1];D=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/finalchk1'
D.mkdir(parents=True,exist_ok=True)
def cp(p):
 q=D/p.relative_to(W);q.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,q)
for n in ['README.md','METHOD.md','REPRODUCE.md']:cp(W/n)
for n in ['start.py','full.py','stop_owned.py','static_finalcheck.py','hazscan.py','report_finalcheck.py','install_environment.py','audit_source.py','curate_finalcheck.py']:cp(W/'drivers'/n)
for n in ['env.sh','rt.py','sustained.py','launch_bridge.py','fixture.py','capture.sh','capture.py','provenance.py','relayout.py','repoint_rocm_packages.py']:cp(W/'patches'/n)
for p in (W/'asmlab').rglob('*'):
 if p.is_file() and p.suffix not in ['.so','.pyc','.o','.co','.hsaco'] and '__pycache__' not in p.parts and 'build' not in p.parts:cp(p)
for n in ['1152-mt16-state.json','1792-mt16-state.json','25600-generator-state.json','aiter-source-reference-hashes.json','aiter-source-reference.json','decisions.json','full-ci-download-checksums.json','full-ci-file-manifest.json','generator-plsin-eligibility.txt','generator-source-hashes.json','generator-working-tree-differences.json','manifest.json','preservation.json','python-packages.json','lineage.json','probe-lineage.json','license-header-audit.json']:cp(W/'specs'/n)
for p in (W/'specs').glob('*.path.diff'):cp(p)
for p in (W/'specs').glob('*.probe.diff'):cp(p)
rs=json.loads((W/'specs/manifest.json').read_text());needed=set();keys=set()
for r in rs:
 for q in r['path_rows']:needed.add(W/q['kernel_path'])
 for v in r['variants']:
  keys.add((r['shape'],v['label']))
  if v['label']!='prod':needed.add(W/(v.get('kernel_path') or v['spec'].split(':')[1].replace('/workspace/','')))
 for p in (W/'results').glob(r['id']+'-*'):
  if p.is_file() and p.suffix in ['.json','.jsonl']:cp(p)
 for p in (W/'results/validation').glob(r['id']+'-*'):
  if p.is_file() and p.suffix=='.json':cp(p)
for p in needed:cp(p)
for n in ['aiter-source-check.json','exact-python-install.json','full-ci-install-audit.json','rocm-python-ci-prefix-adapter.json','stop-audit.json','gpu6-resource.json']:cp(W/'results'/n)
p=D/'results/static.json';p.parent.mkdir(parents=True,exist_ok=True);p.write_text(json.dumps([x for x in json.loads((W/'results/static.json').read_text()) if (x['shape'],x['label']) in keys],indent=2)+'\n')
# Keep private remote addressing and interactive resource history in scratch only.
(D/'RESOURCES.md').write_text('# Resource lifecycle\n\nOnly physical GPU 6 was used. The task containers carried label `round8/finalchk1`, used separate owned tmpfs directories, and mounted the shared immutable environment read-only. Both containers are stopped; see [stop-audit.json](results/stop-audit.json). Remote connection details and interactive resource history are retained outside this public artifact.\n')
p=D/'results/exact-python-install.json';pip=json.loads(p.read_text())
for item in pip.get('install',[]):
 if 'metadata' in item:item['metadata']={k:v for k,v in item['metadata'].items() if k in ['name','version','requires_python','requires_dist']}
p.write_text(json.dumps(pip,indent=2)+'\n')
print('CURATED',len(list(D.rglob('*'))),sum(p.stat().st_size for p in D.rglob('*') if p.is_file()))
