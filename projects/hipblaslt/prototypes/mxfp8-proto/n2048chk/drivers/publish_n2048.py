# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stage current task sources and evidence into the task's own checkout only."""
from pathlib import Path
import json,shutil,sys
w=Path(__file__).resolve().parents[1];t=w/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/n2048chk';t.mkdir(parents=True,exist_ok=True)
def copy(p):
 p=Path(p);a=w/p;assert a.is_file(),a;b=t/p;b.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(a,b)
for n in ['REPRODUCE.md','RESOURCES.md','STATUS.md','input-audit.json']:
 if (w/n).exists():copy(n)
for name in ['RESULTS.md','results.json']:
 if '--sources-only' not in sys.argv and (w/name).exists():copy(name)
for sub in ['asmlab','patches']:
 for p in (w/sub).rglob('*'):
  if p.is_file() and '__pycache__' not in p.parts and p.suffix not in ['.so','.pyc','.bin']:copy(p.relative_to(w))
for p in (w/'drivers').glob('*'):
 if p.is_file() and p.suffix in ['.py','.sh']:copy(p.relative_to(w))
for p in (w/'specs').glob('*.json'):copy(p.relative_to(w))
paths=set()
review_manifests=['review-choice.json','review-entry-v2.json','review-chain.json','review-final-chain.json','review-strong.json','review-route.json','review-route-negative.json','review-route-v2.json','review-route-negative-v2.json']
for name in review_manifests:
 for r in json.loads((w/'specs'/name).read_text()) if (w/'specs'/name).exists() else []:
  paths.update(q['kernel_path'] for q in r.get('path_rows',[]))
  for v in r['variants']:
   if v['label']!='prod':paths.add(v['spec'].split(':')[1].removeprefix('/workspace/'))
   if v.get('audit_parent') and (w/v['audit_parent']).is_file():paths.add(v['audit_parent'])
for name in ['complete-manifest.json','race-controls.json','scale-controls.json','completion-controls.json','drain-controls.json','unaligned-controls.json','unaligned-chain.json','preceding-controls.json','fullwait-controls.json','mfma31-controls.json','panel-controls.json','lifetime-controls.json','survivor-chain.json','lifetime-endpoints.json','acc-controls.json','acc-endpoints.json','safe-manifest.json','v191-controls.json','fixed-chain.json','collision-replay.json','collision-write-replay.json','fused-tuning.json','deferred-proof.json','operand-priority.json','memory-tuning.json','fused-tail.json','vgpr-handoff.json','final-chain.json','repair-extended.json','final-route.json','final-route-negative.json']:
 if not (w/'specs'/name).exists():continue
 for r in json.loads((w/'specs'/name).read_text()):
  paths.update(q['kernel_path'] for q in r.get('path_rows',[]))
  for v in r['variants']:
   if v['label']!='prod':paths.add(v['spec'].split(':')[1].removeprefix('/workspace/'))
epoch='kernels/v191-controls/direct_terminal_v191_fixed_random_epoch.s'
if (w/epoch).exists():paths.add(epoch)
for name in paths:
 copy(name)
 for ext in ['.diff','.hazard.diff']:
  f=Path(name).with_suffix(ext)
  if (w/f).exists():copy(f)
for p in (w/'results').rglob('*'):
 if not p.is_file() or p.suffix not in ['.json','.jsonl','.log','.txt']:continue
 if any(x in p.parts for x in ['cap','build']):continue
 copy(p.relative_to(w))
print('STAGED',sum(p.is_file() for p in t.rglob('*')))
