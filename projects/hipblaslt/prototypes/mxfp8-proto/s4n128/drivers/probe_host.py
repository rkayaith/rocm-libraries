# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Apply the same root/foreign-activity gates to strict-only generated probes."""
from pathlib import Path
import sys,json
W=Path(__file__).resolve().parents[1];sys.argv=[sys.argv[0],'specs/chain-manifest.json']
s=(W/'drivers/batch.py').read_text().split('for r in rows:')[0]
ns=dict(__file__=__file__,__name__='probe_host');exec(compile(s,'batch-prelude','exec'),ns)
before=ns['wait_idle']();ret,samples=ns['invoke'](['python','drivers/probe_generated.py'],dict(RT_BUS='e5'), 'results/probe-generated.log');after=ns['wait_idle']();ss=[before,*samples,after];foreign={};vmax=0
for s in ss:
 for p in s['procs']:
  if not p['ours']:vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
growth=max([max(v)-min(v) for v in foreign.values()] or [0]);g=dict(returncode=ret,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=ret==0 and vmax==0 and growth==0)
(W/'results/probe-generated-gate.json').write_text(json.dumps(g,indent=2)+'\n');(W/'results/probe-generated-gate-samples.jsonl').write_text(''.join(json.dumps(s)+'\n' for s in ss));assert g['pass_'],g
print('STRICT_PROBE_GATE_PASS')
