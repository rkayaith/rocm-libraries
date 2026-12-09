# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Summarize accepted paired windows without comparing unmatched absolute runs."""
from pathlib import Path
import sys,json,statistics as st
W=Path(__file__).resolve().parents[1]
for tag in sys.argv[1:] or ['finalchk2-audit512','finalchk2-audit2048']:
 fs=sorted((W/'results').glob(tag+'-long-r[123].json')) or sorted((W/'results').glob(tag+'-std-r[123].json'))
 if len(fs)<3:print(tag,'pending',len(fs));continue
 ds=[json.loads(p.read_text()) for p in fs];ref=next(n for n in ds[0]['timing'] if n not in ['prod','flydsl','sacL','sacR','previous_final'] and not n.startswith('final_'))
 print(tag,'reference',ref)
 for n in ds[0]['timing']:
  if n in ['sacL','sacR']:continue
  v=[d['timing'][n]['median_us']-d['timing'][ref]['median_us'] for d in ds]
  print(n,round(st.median(d['timing'][n]['median_us'] for d in ds),4),'paired_delta',round(st.median(v),4),'spread',round(max(v)-min(v),4))
