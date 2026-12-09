# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Record exact implementation choices for the current tested manifest."""
import json,re
from pathlib import Path
W=Path(__file__).resolve().parents[1]
vs={(r['shape'],v['label']):v for r in json.loads((W/'specs/manifest.json').read_text()) for v in r['variants']}
audit=json.loads((W/'results/final-source-audit.json').read_text())
for q in audit:
 v=vs[(q['shape'],q['label'])];s=(W/q['source']).read_text()
 if v.get('historical_comparator'):
  q['method']='Historical comparator only: frozen old path bypasses preserved native fused NLL/read features.'
  continue
 replacement=bool(re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',s))
 q['replacement_path']=replacement
 q['method']='Generated fused NLL transplanted into the replacement final tile; native PLR1, individual global-load spreading and scale-byte mapping retained.' if replacement else 'Generated fused NLL retained; original generated prologue/generic fallback retained.'
 q['generated_fused_nll_present']='/* NLL_C1_FUSED start */' in s
 if replacement:
  assert q['generated_fused_nll_present'] and 'label_PLSKEEP_GenericFinal:' in s and 'native PLR1/SPREAD' in s
  q['scale_read_implementation']='native aligned group reads' if 'native aligned scale group' in s or 'aligned scale group, both K halves' in s else 'equivalent mapped hand group reads'
(W/'results/preservation-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
print('PRESERVATION_AUDIT',len(audit))
