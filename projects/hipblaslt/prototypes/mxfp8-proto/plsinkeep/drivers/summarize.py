# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Print medians of paired deltas from accepted complete run sets."""
from pathlib import Path
import sys,json,statistics as st
W=Path(__file__).resolve().parents[1]
rows=json.loads((W/(sys.argv[1] if len(sys.argv)>1 else 'specs/manifest.json')).read_text())
for r in rows:
 tag=r.get('id',r['shape']);paths=sorted((W/'results').glob(tag+'-long-r*.json')) or sorted((W/'results').glob(tag+'-std-r*.json'))
 paths=[p for p in paths if p.with_name(p.stem+'-gate.json').exists() and json.loads(p.with_name(p.stem+'-gate.json').read_text()).get('pass_')]
 if len(paths)<3:print(r['shape'],'INCOMPLETE',len(paths));continue
 ds=[json.loads(p.read_text()) for p in paths];print(r['shape'],'FlyDSL',st.median(d['timing']['flydsl']['median_us'] for d in ds),'orders',len(ds));last=None
 for q in r['path_rows']:
  label=q['label'];vs=[d['timing'][label]['median_us'] for d in ds];deltas=[d['timing'][label]['median_us']-d['timing'][last]['median_us'] for d in ds] if last else [0]
  print(label,round(st.median(vs),4),'delta',round(st.median(deltas),4),'spread',round(max(deltas)-min(deltas),4));last=label
