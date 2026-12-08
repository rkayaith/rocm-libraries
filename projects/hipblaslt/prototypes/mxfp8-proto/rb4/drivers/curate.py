# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib,shutil
W=Path(__file__).resolve().parents[1];D=W/'incoming'
read=lambda p:json.loads(p.read_text());write=lambda p,d:p.write_text(json.dumps(d,indent=2)+'\n');sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
rs=read(D/'specs/manifest.json');shapes={r['shape'] for r in rs};ls=[x for x in read(D/'specs/lineage.json') if x['shape'] in shapes];assert len(rs)==4 and len(ls)==71
for x in ls:
 p=D/x['output'];assert sha(p)==x['output_sha256'],x['output']
 if x.get('parent'):
  par=D/x['parent'];assert sha(par)==x['parent_sha256'],x['parent']
  expected=''.join(difflib.unified_diff(par.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=x['parent'],tofile=x['output']))
  assert (D/x['diff']).read_text()==expected,x['diff']
 ancestor=D/x['generated_ancestor'];assert ancestor.exists(),ancestor
 x['generated_ancestor_sha256']=sha(ancestor);x['settings']=x['generator_settings'];x['config']=x['generator_config'];assert (D/x['generator_config']).exists()
 if x.get('fallback_reason'):
  decision=read(D/'results'/('default-probe-4096n128-decision.json' if x['shape']=='128_1280_4096' else 'default-probe-5120-decision.json'));assert not decision['passed'] and decision['returncode']==134 and not decision['timed']
  x['fallback_reason']='The corrected guarded generic-prologue port on this shape’s branch-default parent failed the independent unmapped-tail probe with a GPU write access fault (return code 134). Generated tuned/base rows retain branch defaults.'
  x['fallback_decision']='results/'+('default-probe-4096n128-decision.json' if x['shape']=='128_1280_4096' else 'default-probe-5120-decision.json')
write(D/'specs/lineage.json',ls)
write(D/'results/static.json',[x for x in read(D/'results/static.json') if x['shape'] in shapes])
p=D/'specs/source-lineage-port.json';d=read(p)
if isinstance(d,list):write(p,[x for x in d if x.get('shape') in shapes])
else:write(p,dict(scope='Large-N schedule provenance resides in the separate LARGEN-HANDOFF.md archive',original_keys=list(d)))
old=read(D/'results/default-ports-failed.json');failure=[]
for sh,n in [('128_1280_4096','4096n128'),('32_2048_5120','5120')]:
 decision=read(D/f'results/default-probe-{n}-decision.json');p=D/f'probes/{sh}-default-generic.s';assert sha(p)==decision['source_sha256']
 failure.append(dict(shape=sh,decision=f'results/default-probe-{n}-decision.json',log=f'results/probe-default-{n}.log',source=f'probes/{sh}-default-generic.s',source_sha256=sha(p),returncode=decision['returncode'],timed=False,failure='Memory access fault under unmapped-tail guards: write access to a read-only page',resolution='Use pinned branch PostLoopStoreInNll=0 generated ancestor for hand rows; tuned/base generated rows retain branch defaults'))
write(D/'results/default-ports-failed.json',dict(shapes=[x['shape'] for x in failure],failures=failure))
keep=set()
for x in ls:
 for k in ['output','parent','diff','generated_ancestor']:
  if x.get(k):keep.add(x[k])
 for k in ['padding','bridge_hazards','epilogue_hazards']:
  for v in x.get(k,{}).values():
   if isinstance(v,str) and v.startswith('/workspace/') and (D/v.removeprefix('/workspace/')).exists():keep.add(v.removeprefix('/workspace/'))
for x in read(D/'results/static.json'):
 for k in ['padding']:
  for v in (x.get(k) or {}).values():
   if isinstance(v,str) and v.startswith('/workspace/') and (D/v.removeprefix('/workspace/')).exists():keep.add(v.removeprefix('/workspace/'))
for p in (D/'kernels/default').glob('*'):keep.add(str(p.relative_to(D)))
for folder in ['kernels','fallback/kernels']:
 for p in (D/folder).rglob('*'):
  if p.is_file() and str(p.relative_to(D)) not in keep:p.unlink()
# Deliver the four main chains and the CPU-only handoff inventory, without duplicating rb5’s kernels.
for name in ['STATUS.md','RESOURCES.md','LARGEN-HANDOFF.md']:shutil.copy2(W/name,D/name)
for name in ['summarize.py','curate.py','archive.py']:shutil.copy2(W/'drivers'/name,D/'drivers'/name)
write(D/'results/delivery-audit.json',dict(main_chains=4,nondefault_rows=len(ls),all_source_hashes_match=True,all_parent_hashes_match=True,all_adjacent_diffs_match=True,all_generated_ancestor_hashes_recorded=True,large_n_gpu_work=False,investigated_variants=False,container_stopped=read(D/'results/final-stop-audit.json')['container_stopped']))
print('CURATED',len(ls),'rows')
