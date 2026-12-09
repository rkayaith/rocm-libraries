# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,os,subprocess as sp,sys
from datetime import datetime,timezone
w=Path(__file__).resolve().parents[1];os.chdir(w);r=json.loads((w/'specs/unaligned-chain.json').read_text())[0];c=json.loads((w/'specs/fullwait-controls.json').read_text())[0];good=[]
for v in c['variants']:
 ok=True
 for name in ['forward','reverse','random-load']:
  p=w/f'results/extended-fullwait-{name}.json';g=w/f'results/extended-fullwait-{name}-gate.json'
  if not p.exists() or not g.exists():ok=False;break
  gate=json.loads(g.read_text());q=json.loads(p.read_text())['check'][v['label']]
  ok &= gate['returncode']==0 and gate['foreign_vram_max']==0 and gate['foreign_gfx_ns_growth']==0 and q['ok'] and q['deterministic'] and q['stress_mismatches']==0 and q['strict_slot_checks']==130000
 if ok:good.append(v)
print('SURVIVORS',[v['label'] for v in good],flush=True)
if not good:sys.exit(0)
if datetime.now(timezone.utc)>datetime(2026,12,9,23,0,tzinfo=timezone.utc):print('SKIP_DEADLINE',flush=True);sys.exit(0)
r['id']='survivor-chain';r['variants']+=good
(w/'specs/survivor-chain.json').write_text(json.dumps([r],indent=2)+'\n')
sp.run([sys.executable,'drivers/batch.py','specs/survivor-chain.json'],check=True)
