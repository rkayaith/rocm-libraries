# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys,difflib
sys.path.insert(0,'patches');import hazscan
w=Path('/workspace');sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
a=json.loads((w/'specs/generator-source-audit.json').read_text());diff=[]
for n,h in a['files'].items():
 p=w/'generator'/n
 if not p.is_file() or sha(p)!=h:diff.append(n)
assert not diff,diff
(w/'results/generator-source-audit.json').write_text(json.dumps(dict(revision=a['commit'],differences=diff,checked_files=len(a['files'])),indent=2)+'\n')
r=json.loads((w/'specs/manifest.json').read_text())[0];haz=[];lin=json.loads((w/'specs/source-lineage-port.json').read_text());by={x['label'].replace('-','_'):x for x in lin}
for v in r['variants']:
 p=v['spec'].split(':')[1]
 if p=='prod':continue
 p=Path(p)
 if v['label'] in by:
  raw=p.with_suffix('.raw.s');raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p)
  assert fix['remaining']==0,fix
  parent=w/by[v['label']]['parent'];df=w/by[v['label']]['diff'];df.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(parent),tofile=str(p))))
  by[v['label']].update(parent_sha256=sha(parent),output_sha256=sha(p),raw_sha256=sha(raw),hazard_fix=fix)
 v['sha256']=sha(p);scan=hazscan.scan(p);scan['vmcnt_ordering_hits']=hazscan.vmscan(p)
 assert not scan['sites'] and not scan['vmcnt_ordering_hits'],(p,scan)
 haz.append(dict(label=v['label'],sha256=v['sha256'],audit=scan))
(w/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n');(w/'specs/full-hazard-audit.json').write_text(json.dumps(haz,indent=2)+'\n');(w/'specs/source-lineage.json').write_text(json.dumps(lin,indent=2)+'\n');print('FROZEN',len(haz))
