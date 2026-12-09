# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Retire entry scalar loads before reading the exact launch eligibility."""
from pathlib import Path
import json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text())
for r in rs:
 if r['M']!=25600:continue
 for label in ['specialized_guarded_epilogue','n25600_spro']:
  p=W/'kernels'/f'{r["shape"]}-{label}.s';s=p.read_text();a='/* PLSKEEP exact specialized-entry guard; original setup on ineligible args */\n'
  assert s.count(a)==1
  s=s.replace(a,a+'s_waitcnt lgkmcnt(0) // retire preloaded-path scalar arguments before guard\n');p.write_text(s)
  for v in r['variants']:
   if v['label']==label or (label=='n25600_spro' and v['label']=='probe_load_spread'):v['sha256']=hashlib.sha256(s.encode()).hexdigest()
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n')
print('ENTRY_GUARD_ARGUMENT_WAIT_FIXED')
