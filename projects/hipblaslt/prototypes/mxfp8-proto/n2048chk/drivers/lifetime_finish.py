# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,os,sys,subprocess as sp
from datetime import datetime,timezone
w=Path(__file__).resolve().parents[1];os.chdir(w)
sp.run([sys.executable,'drivers/lifetime_batch.py','specs/lifetime-controls.json'],check=True)
c=json.loads((w/'specs/lifetime-controls.json').read_text())[0];good=[]
for v in c['variants']:
 ok=True
 for name in ['forward','reverse','random-load']:
  p=w/f'results/extended-lifetime-{name}.json';g=json.loads((w/f'results/extended-lifetime-{name}-gate.json').read_text());q=json.loads(p.read_text())['check'][v['label']]
  ok &= g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and q['ok'] and q['deterministic'] and q['strict_slot_checks']==78000 and q['stress_mismatches']==0
 if ok:good.append(v)
print('LIFETIME_SURVIVORS',[v['label'] for v in good],flush=True)
if not good:sys.exit(0)
if datetime.now(timezone.utc)>datetime(2026,12,9,23,7,tzinfo=timezone.utc):print('SKIP_ENDPOINT_DEADLINE',flush=True);sys.exit(0)
r=json.loads((w/'specs/unaligned-chain.json').read_text())[0];labels=['prod','epilogue_overlap','direct_terminal','previous_final','epilogue_overlap_unaligned','direct_terminal_unaligned'];r['variants']=[v for v in r['variants'] if v['label'] in labels];r['variants'] += [next(v for v in json.loads((w/'specs/fullwait-controls.json').read_text())[0]['variants'] if v['label']=='epilogue_overlap_both0')]+good;r.update(id='lifetime-endpoints',path_rows=[])
(w/'specs/lifetime-endpoints.json').write_text(json.dumps([r],indent=2)+'\n');sp.run([sys.executable,'drivers/batch.py','specs/lifetime-endpoints.json'],check=True)
