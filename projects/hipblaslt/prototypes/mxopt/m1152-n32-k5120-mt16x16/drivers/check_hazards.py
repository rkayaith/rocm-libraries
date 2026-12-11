# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Scan every final row, retaining stock hazard patterns for generic fallbacks."""
from pathlib import Path
from collections import Counter
import json,re
from hazscan import scan
W=Path(__file__).resolve().parents[1];records=[]
def signature(h):return (h['text'],tuple(sorted(h['need'].items())))
for M in [1152,1792]:
 for mode in [1,0]:
  baseline=scan(W/'alloff-baseline'/str(M)/f'base-plsin{mode}.s');stock=Counter(signature(h) for h in baseline['hits'])
  for p in sorted((W/'span-trim'/str(M)).glob(f'*-plsin{mode}.s')):
   r=scan(p);s=p.read_text();hits=Counter(signature(h) for h in r['hits']);new=hits-stock
   # Tuned has its own stock output and PLSIN topology.
   if p.name.startswith('tuned-'):
    baseline_t=scan(W/'alloff-baseline'/str(M)/p.name);new=hits-Counter(signature(h) for h in baseline_t['hits'])
   lo=s[:s.index('/* consume K tile 0 */')].count('\n')+1 if '/* consume K tile 0 */' in s else None
   hi=s[:s.index('label_MxoptMt16Unsupported:')].count('\n')+1 if lo else None
   loop=[h for h in r['hits'] if lo and lo<=h['line']<hi]
   renamed=[]
   for (text,need),count in list(new.items()):
    normalize=lambda t:re.sub(r'\b([sva])(?:\d+|\[[\d:]+\])',r'\1REG',t)
    matches=[h for h in r['hits'] if signature(h)==(text,need)]
    if all(h['label']=='label_GSUC_TL' for h in matches) and any(normalize(h['text'])==normalize(text) and tuple(sorted(h['need'].items()))==need for h in baseline['hits']):
     renamed.append(dict(text=text,need=dict(need),count=count,label='label_GSUC_TL'));del new[(text,need)]
   record=dict(M=M,mode=mode,kernel=str(p.relative_to(W)),hazards=r,stock_register_renames=renamed,stock_pattern=True if not new else False,new_patterns=[dict(text=t,need=dict(n),count=c) for (t,n),c in new.items()],native_loop_hazards=loop)
   records.append(record);print(p.name,r['sites'],'stock_patterns',not new,'native_loop',len(loop),flush=True)
(W/'evidence/final-hazards.json').write_text(json.dumps(records,indent=2)+'\n')
assert all(r['stock_pattern'] and not r['native_loop_hazards'] for r in records)
