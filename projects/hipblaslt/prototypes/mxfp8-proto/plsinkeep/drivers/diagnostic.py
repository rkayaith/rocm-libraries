# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,hashlib,difflib
W=Path(__file__).resolve().parents[1];rows=json.loads((W/'specs/manifest.json').read_text());out=[]
for r in rows:
 for v in r['variants']:
  if v['label']=='prod' or v.get('historical_comparator'):continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();sites=[]
  for label in re.findall(r'^(label_(?:NLL_C[01]_PlainNLL|DoPostLoopStore|PLSKEEP_GenericFinal|specfirst_invalid|FP_Fallback)):',s,re.M):
   s=s.replace(label+':',label+':\ns_trap 2 // PLSKEEP diagnostic: generic store reached for eligible benchmark',1);sites.append(label)
  assert sites
  d=W/'kernels/diagnostic'/p.name;d.parent.mkdir(exist_ok=True);d.write_text(s);d.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(W)),tofile=str(d.relative_to(W)))))
  parts=v['spec'].split(':');parts[0]='proof_'+v['label']+'='+parts[0].split('=')[1];parts[1]='/workspace/'+str(d.relative_to(W))
  out.append(dict(shape=r['shape'],label=v['label'],diagnostic_label='proof_'+v['label'],spec=':'.join(parts),sites=sites,parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),diagnostic_sha256=hashlib.sha256(d.read_bytes()).hexdigest()))
(W/'specs/diagnostics.json').write_text(json.dumps(out,indent=2)+'\n');print('DIAGNOSTICS',len(out))
