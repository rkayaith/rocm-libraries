# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Deadline-bounded terminal accumulator readback diagnostic and full paired chain."""
from pathlib import Path
import json,os,sys,subprocess as sp
from datetime import datetime,timezone
w=Path(__file__).resolve().parents[1];os.chdir(w)
sp.run([sys.executable,'drivers/acc_batch.py','specs/acc-controls.json'],check=True)
v=json.loads((w/'specs/acc-controls.json').read_text())[0]['variants'][0];ok=True
for name in ['forward','reverse','random-load']:
 g=json.loads((w/f'results/extended-acc-{name}-gate.json').read_text());q=json.loads((w/f'results/extended-acc-{name}.json').read_text())['check'][v['label']]
 ok &= g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and q['ok'] and q['deterministic'] and q['strict_slot_checks']==78000 and q['stress_mismatches']==0
print('ACC_SURVIVOR',ok,flush=True)
if not ok:sys.exit(0)
if datetime.now(timezone.utc)>datetime(2026,12,9,23,10,tzinfo=timezone.utc):print('SKIP_CHAIN_DEADLINE',flush=True);sys.exit(0)
r=json.loads((w/'specs/unaligned-chain.json').read_text())[0];labels=['prod','epilogue_overlap','direct_terminal','previous_final'];r['variants']=[q for q in r['variants'] if q['label'] in labels]+[v];r.update(id='acc-endpoints',path_rows=[]);(w/'specs/acc-endpoints.json').write_text(json.dumps([r],indent=2)+'\n');sp.run([sys.executable,'drivers/batch.py','specs/acc-endpoints.json'],check=True)
