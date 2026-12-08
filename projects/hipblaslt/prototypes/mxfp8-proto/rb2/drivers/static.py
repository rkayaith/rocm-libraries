# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib,difflib,subprocess,time
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
rs=json.loads((W/'specs/manifest.json').read_text());prov=json.loads((W/'specs/provenance.json').read_text());ledger={q['label']:q for q in prov}
(W/'kernels/raw').mkdir(exist_ok=True);(W/'results/static').mkdir(exist_ok=True)
prev=None
for v in rs[0]['variants']:
 if v['label']=='prod':continue
 p=W/v['kernel_path'];raw=W/'kernels/raw'/p.name
 if not raw.exists():raw.write_bytes(p.read_bytes())
 q=ledger[v['label']];q['raw_source_sha256']=sha(raw);q['parent_sha256']=sha(prev) if prev and v['label']!='initm128_base' else None
 before=hazscan.scan(raw)
 if before['hits']:fix=hazscan.fix(raw,p)
 else:p.write_bytes(raw.read_bytes());fix={'remaining':0}
 after=hazscan.scan(p);assert not after['hits'],(v['label'],after)
 v['sha256']=sha(p);q.update(source_sha256=sha(p),hazard_scan_before=before,hazard_fix=fix,hazard_scan_after=after)
 if prev:
  diff=''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=prev.name,tofile=p.name));(W/'ports'/f"{v['label']}-timed.diff").write_text(diff);q['ported_diff']='ports/'+v['label']+'-timed.diff'
 else:q['ported_diff']=None
 q['hazard_padding_diff']='ports/'+v['label']+'-hazard.diff';(W/q['hazard_padding_diff']).write_text(''.join(difflib.unified_diff(raw.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=raw.name,tofile=p.name)))
 (W/'specs/provenance.json').write_text(json.dumps(prov,indent=2)+'\n');(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n')
 print('STATIC_PASS',v['label'],len(before['hits']),sha(p),flush=True);prev=p
print('STATIC_DONE',flush=True)
