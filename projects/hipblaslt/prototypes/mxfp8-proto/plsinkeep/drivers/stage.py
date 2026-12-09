# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stage only completed chains and their reviewable evidence in our checkout."""
from pathlib import Path
import json,shutil
W=Path(__file__).resolve().parents[1]
D=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/plsinkeep'
rows=json.loads((W/'specs/final-manifest.json').read_text())
shapes={r['shape'] for r in rows}
names={f'm{r["M"]}n{r["N"]}k{r["K"]}-miav1' for r in rows}
if '32_1280_4096' in shapes:names.add('m4096n32k1280-onewave')
if '128_1280_4096' in shapes:names.add('m4096n128k1280-xcc8')
def copy(p):
 p=Path(p);src=W/p
 assert src.is_file(),p
 dst=D/p;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst)
def filtered(p,data):
 dst=D/p;dst.parent.mkdir(parents=True,exist_ok=True);dst.write_text(json.dumps(data,indent=2)+'\n')
for p in ['METHOD.md','STATUS.md','RESOURCES.md','RESULTS.md','results.json']:
 if (W/p).exists():copy(p)
filtered('input-audit.json',[q for q in json.loads((W/'input-audit.json').read_text()) if q['shape'] in shapes])
for p in (W/'drivers').glob('*'):
 if p.is_file() and p.name not in ['debug_probe.py']:copy(p.relative_to(W))
for p in ['empty.json','generator-source-audit.json','generator-source.diff','parent-generation-source-audit.json','parent-generation-source.diff','decisions.json','rebuild-decisions.json']:
 if (W/'specs'/p).exists():copy('specs/'+p)
for p in ['manifest.json','final-manifest.json','frozen-manifest.json']:
 data=rows if p!='frozen-manifest.json' else [r for r in json.loads((W/'specs'/p).read_text()) if r['shape'] in shapes]
 filtered('specs/'+p,data)
for p in ['diagnostics.json','removed-rows.json']:
 filtered('specs/'+p,[q for q in json.loads((W/'specs'/p).read_text()) if q['shape'] in shapes])
filtered('specs/generation-manifest.json',[q for q in json.loads((W/'specs/generation-manifest.json').read_text()) if q['name'] in names])
for n in names:
 copy('specs/'+n+'-config.json')
 for p in (W/'kernels/generated'/n).glob('*'):
  if p.suffix in ['.s','.json']:copy(p.relative_to(W))
for r in rows:
 for v in r['variants']:
  if v['label']=='prod':continue
  copy(v['spec'].split(':')[1].removeprefix('/workspace/'));copy(v['frozen_path'])
  copy('diffs/'+r['shape']+'/'+v['label']+'.diff')
 copy('kernels/default/'+r['shape']+'.disasm')
for q in json.loads((W/'specs/diagnostics.json').read_text()):
 if q['shape'] in shapes:copy(q['spec'].split(':')[1].removeprefix('/workspace/'))
for p in ['generation.json','static.json','final-source-audit.json','preservation-audit.json','native-default-audit.json']:
 if (W/'results'/p).exists():
  data=json.loads((W/'results'/p).read_text())
  filtered('results/'+p,[q for q in data if q.get('shape') in shapes or q.get('name') in names])
data=json.loads((W/'results/runtime-static.json').read_text());data['rows']=[q for q in data['rows'] if q['shape'] in shapes];filtered('results/runtime-static.json',data)
for p in (W/'results').glob('*'):
 if not p.is_file() or p.suffix not in ['.json','.log','.jsonl']:continue
 if len(shapes)==1 and p.name in ['validation-miav-final.log','native-alpha2-probe.log']:continue
 if p.name in ['generation.json','static.json','runtime-static.json','final-source-audit.json','preservation-audit.json']:continue
 if any(sh in p.name for sh in shapes) or ('32_1280_4096' in shapes and ('m4096' in p.name or 'onewave' in p.name or 'miav' in p.name)) or p.name in ['container-start-audit.json','container-audit.json','aiter-source-check.json','exact-python-install.json','final-stop-audit.json','native-xcc.json','native-default-audit.json']:
  copy(p.relative_to(W))
for p in (W/'results/validation').glob('*'):
 if p.is_file() and p.suffix in ['.json','.log'] and any(sh in p.name or f'm{r["M"]}n{r["N"]}k{r["K"]}' in p.name for sh in shapes for r in rows):copy(p.relative_to(W))
for p in ['projects/hipblaslt/tensilelite/tensilelite/Components/Subtile/Kernel.py','projects/hipblaslt/tensilelite/tensilelite/KernelWriterModules.py','projects/hipblaslt/tensilelite/CLAUDE.md']:
 if (W/'generator'/p).exists():copy('generator/'+p)
if '128_1280_4096' in shapes:copy('kernels/native-xcc.s.inc')
for fr in json.loads((W/'specs/frozen-manifest.json').read_text()):
 if fr['shape'] in shapes:
  for v in fr['variants']:copy(v['frozen_path'])
if '32_1280_4096' in shapes:
 copy('specs/completed-32_1280_4096.json')
 for n in [2,3,4]:
  for name in [f'experiment-v{n}.json',f'experiment-v{n}-source-audit.json']:
   if (W/'specs'/name).exists():copy('specs/'+name)
  audit=W/f'specs/experiment-v{n}-source-audit.json'
  if audit.exists():
   for q in json.loads(audit.read_text()):copy(q['archive_source'])
print('STAGED',len(rows),'chains',D)

# Retain exact preimages and small interaction experiments for completed chains.
for sh in shapes:
 for p in (W/'specs').glob('*'+sh+'*.json'):
  if p.name.startswith(('completed-','ready2-','selected-','other-v','archive-')):copy(p.relative_to(W))
 for d in (W/'kernels/experiment-archive').glob('*'+sh):
  for p in d.glob('*.s'):copy(p.relative_to(W))
 if sh in ['32_1280_8192','32_2048_5120']:
  for name in (['8192-barrier-manifest.json','8192-orphan-manifest.json'] if sh=='32_1280_8192' else ['5120-orphan-manifest.json','5120-align-confirm.json']):
   if (W/'specs'/name).exists():
    copy('specs/'+name)
    for rr in json.loads((W/'specs'/name).read_text()):
     for v in rr['variants']:
      if v['label']!='prod':copy(v['spec'].split(':')[1].removeprefix('/workspace/'))

if '128_1280_4096' in shapes:
 for name in ['n128-refine.json','n128-tail.json','n128-combinations.json']:
  copy('specs/'+name)
  for rr in json.loads((W/'specs'/name).read_text()):
   for v in rr['variants']:
    if v['label']!='prod':copy(v['spec'].split(':')[1].removeprefix('/workspace/'))

if '128_1280_4096' in shapes:
 for p in ['kernels/native-xcc-original.s.inc','results/native-xcc-original.json','specs/xcc-generator-source.diff','specs/xcc-generator-fix.json','generator/projects/hipblaslt/tensilelite/tensilelite/Components/WorkGroupMappingAlgos.py']:copy(p)
