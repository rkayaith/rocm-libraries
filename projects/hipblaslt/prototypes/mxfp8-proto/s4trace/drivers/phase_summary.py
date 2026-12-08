# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Selected-CU wave phase spans in shader cycles; no additive GPU latency attribution."""
from pathlib import Path
import json,statistics as st,sys
root=Path(sys.argv[1]);rows=[]
for p in sorted(root.glob('att-*-raw/ui_output*')):
 by={r[2]:r[0] for r in json.loads((p/'code.json').read_text())['code']};vals=[]
 for f in sorted(p.glob('se*_sm*_sl*_wv*.json')):
  w=json.loads(f.read_text())['wave'];ins=w['instructions'];mf=[r[0] for r in ins if by.get(r[4],'').startswith('v_mfma_scale')]
  if not mf:continue
  assert len(mf)==1536
  vals.append(dict(prologue=mf[0]-w['begin'],compute=mf[-1]-mf[0],epilogue=w['end']-mf[-1],total=w['end']-w['begin']))
 rows.append(dict(target=p.parent.name,dispatch=p.name,waves=len(vals),median_shader_cycles={k:st.median(v[k] for v in vals) for k in vals[0]},range_shader_cycles={k:[min(v[k] for v in vals),max(v[k] for v in vals)] for k in vals[0]}))
Path(sys.argv[2]).write_text(json.dumps(dict(scope=__doc__,traces=rows),indent=2)+'\n');print(json.dumps(rows,indent=2))
