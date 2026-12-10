# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Exact selected-path comparisons for the specialized-entry suffix."""
from pathlib import Path
import json,difflib,sys
from paths import inspect
W=Path(__file__).resolve().parents[1]
folder=sys.argv[1];chain=json.loads((W/'specs/chain-draft.json').read_text());records=[]
for row in chain[12:]:
 g=W/folder/(row['label']+'-plsin1.s');h=W/row['hand_spec'].split('/workspace/')[1].split(':')[0]
 a,b=inspect(g,'generated'),inspect(h,'hand')
 for p,q in [(g,a),(h,b)]:
  ls=p.read_text().splitlines();q['selected_text']=[ls[i-1] for i in q['executed_lines']]
  first=next(i for i,s in enumerate(q['selected_text']) if s.startswith('v_mfma'));last=max(i for i,s in enumerate(q['selected_text']) if s.startswith('v_mfma'))
  q['phase_counts']=[first,last-first+1,len(q['selected_text'])-last-1]
 ops={k:a['opcounts'].get(k,0)-b['opcounts'].get(k,0) for k in sorted(set(a['opcounts'])|set(b['opcounts']))};ops={k:v for k,v in ops.items() if v}
 diff=''.join(difflib.unified_diff([s+'\n' for s in b['selected_text']],[s+'\n' for s in a['selected_text']],fromfile=str(h.relative_to(W)),tofile=str(g.relative_to(W))))
 name=f'round2-row-{row["index"]}-selected.diff';(W/'evidence'/name).write_text(diff)
 records.append(dict(row=row['index'],generated=a,hand=b,opcode_delta_generated_minus_hand=ops,diff='drivers/evidence/'+name))
(W/'evidence/round2-row-path-comparison.json').write_text(json.dumps(records,indent=2)+'\n')
print('ROW_SUFFIX_COMPARISONS',[(q['row'],q['generated']['instructions']-q['hand']['instructions']) for q in records])
