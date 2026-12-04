"""Stage only compact task artifacts; exclude captures, kernel copies and invalid timings."""
import json,shutil
from pathlib import Path
W=Path(__file__).resolve().parents[1];D=W/'rocm-libraries/projects/hipblaslt/prototypes/mxfp8-proto/chaincap-a';D.mkdir(parents=True,exist_ok=True)
def put(p):
 q=D/p.relative_to(W);q.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,q)
for name in ('README.md','RESULTS.md','STATUS.md'):put(W/name)
for sub in ('patches','specs'):
 for p in (W/sub).rglob('*'):
  if p.is_file() and '__pycache__' not in p.parts and p.suffix in ('.py','.sh','.patch','.json'):put(p)
for name in ('environment-audit.json','preflight.json','summary.json','verification.json','accepted-fixes.json','fixed-binary-scans.json','shutdown.json'):
 p=W/'results'/name
 if p.exists():put(p)
for r in json.loads((W/'specs/manifest-fixed.json').read_text()):
 p=W/f"results/negative-{r['tag']}.json"
 if p.exists():put(p)
 for binding in r['bindings']:
  for i in range(1,7):
   tag=f"{r['tag']}-{binding}-r{i}";p=W/f'results/{tag}.json';g=W/f'results/idle/{tag}-gate.json'
   if p.exists() and g.exists() and json.loads(g.read_text()).get('pass_'):
    put(p);put(g)
    # Preserve all gate telemetry attempts: rejected runs' numeric timings are excluded.
    for f in (W/'results/idle').glob(tag+'-attempt*.jsonl'):put(f)
print('Delivery files',sum(p.is_file() for p in D.rglob('*')),'bytes',sum(p.stat().st_size for p in D.rglob('*') if p.is_file()))
