# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Summarize only within-order paired deltas from complete gated runs."""
from pathlib import Path
import json,statistics as st,sys
W=Path(__file__).resolve().parents[1]
tag=sys.argv[1];rs=[json.loads((W/f'results/{tag}-long-r{i}.json').read_text()) for i in [1,2,3]]
assert all(json.loads((W/f'results/{tag}-long-r{i}-gate.json').read_text())['pass_'] for i in [1,2,3])
def pair(a,b):
 ds=[r['timing'][a]['median_us']-r['timing'][b]['median_us'] for r in rs]
 return dict(median_us=st.median(ds),spread_us=max(ds)-min(ds),orders_us=ds)
labels=list(rs[0]['timing']);out={}
if tag=='round2-resumed-panel-hand-cost':
 for a in ['g17','serial17','base17','serialmask17']:
  out[a+'_minus_h17']=pair(a,'h17');out[a+'_minus_g17']=pair(a,'g17')
 for kind in ['g','serial','base','serialmask']:
  out[kind+'_xcc8_minus_xcc2']=pair(kind+'13',kind+'12')
  out[kind+'_specialized_minus_hand']=pair(kind+'12','h12')
 for label in labels:
  if label.startswith('hc_'):out[label+'_minus_hc_baseline']=pair(label,'hc_baseline')
else:
 out['final_minus_hand']=pair('g17','h17')
 for a in ['g12','g13','g16','g17']:out[a+'_minus_h'+a[1:]]=pair(a,'h'+a[1:])
 for label in labels:
  if label.startswith(('hc_','hb_')):out[label+'_minus_h17']=pair(label,'h17')
for key,q in out.items():print(key,round(q['median_us'],7),'spread',round(q['spread_us'],7),q['orders_us'])
(W/f'results/{tag}-paired-summary.json').write_text(json.dumps(out,indent=2)+'\n')
