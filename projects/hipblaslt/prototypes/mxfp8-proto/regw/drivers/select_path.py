# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Select the built, measured M4096 N32 no-entry path only outside noise."""
from pathlib import Path
import json,statistics as st
W=Path(__file__).resolve().parents[1];p=W/'specs/small-manifest.json';rows=json.loads(p.read_text());out=[]
for r in rows:
 if r['M']!=4096:continue
 ds=[json.loads((W/f"results/{r['id']}-std-r{i}.json").read_text()) for i in range(1,4)]
 for i,d in enumerate(ds,1):
  g=json.loads((W/f"results/{r['id']}-std-r{i}-gate.json").read_text());assert g['pass_']
  assert set(d['timing'])=={v['label'] for v in r['variants']}|{'flydsl','sacL','sacR'}
  for v in r['variants']:
   if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==v['sha256']
 delta=lambda a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 spread=lambda xs:max(xs)-min(xs)
 xs=delta('no_entry_final','weight_lookahead');entry=delta('entry','epilogue');drop=max(xs)<0 and -st.median(xs)>spread(xs)
 rec=dict(shape=r['shape'],removed_from_final=drop,no_entry_minus_with_entry_paired_delta_us=st.median(xs),no_entry_minus_with_entry_spread_us=spread(xs),folded_entry_step_paired_delta_us=st.median(entry),folded_entry_step_spread_us=spread(entry),cross_tile_lds_prefetch_requires_entry_fill=False,dependency_evidence='no_entry_prefetch, no_entry_final and no_entry_lds are built and fully validated in the same complete paired set; lrp=1 retained without entry order or pre=2 retune')
 initial=r['path_rows'][:next(i for i,q in enumerate(r['path_rows']) if q['label']=='epilogue')+1]
 labels=['no_entry_prefetch','no_entry_activation','no_entry_allcu','no_entry_register_weights','no_entry_final']
 variants={v['label']:v for v in r['variants']};lineage=json.loads((W/'specs/small-lineage.json').read_text())
 for n in labels:
  x=next(x for x in lineage if x['shape']==r['shape'] and x['label']==n)
  initial.append(dict(label=n,description=x['description'],produced_by='hand-patched assembly',kernel_path=x['path'],requires_register_weights=n=='no_entry_final',reason='Schedules VGPR weight buffers; an equivalent LDS schedule is validated.' if n=='no_entry_final' else 'Supports generated LDS weights; entry-fill is absent.'))
 r['register_step']='no_entry_register_weights'
 initial[-1]['description']='weight-prefetch-lookahead: three weight tiles ahead, with entry-fill absent'
 initial[-1]['reason']='Schedules VGPR weight buffers; the following entry-fill step recovers the benefit of this window.'
 if drop:
  r['final']='no_entry_final';r['removal']='no_entry_lds';r['comparators_extra']=['weight_lookahead','entry']
 else:
  x=next(x for x in lineage if x['shape']==r['shape'] and x['label']=='weight_lookahead')
  initial.append(dict(label='weight_lookahead',description='entry-fill: one folded step applying the final two-tile early fill and retuned entry order after register lookahead; reordered final',produced_by='hand-patched assembly',kernel_path=x['path'],requires_register_weights=False,reason='Functionally supports LDS weights, but its timing benefit appears after register-prefetch lookahead.'))
  r['final']='weight_lookahead';r['removal']='removal';r['comparators_extra']=['entry','register_weights','no_entry_lds']
  rec['reordered_after_register_lookahead']=True
  rec['selected_entry_step_paired_delta_us']=-st.median(xs)
  rec['selected_lookahead_step_paired_delta_us']=st.median(delta('no_entry_final','no_entry_register_weights'))
 r['path_rows']=initial
 r['entry_fill_decision']=rec;out.append(rec)
p.write_text(json.dumps(rows,indent=2)+'\n');(W/'results/entry-fill-decision.json').write_text(json.dumps(out,indent=2)+'\n');print('ENTRY_FILL_DECISION',out)

from lineage_paths import refresh
refresh()
