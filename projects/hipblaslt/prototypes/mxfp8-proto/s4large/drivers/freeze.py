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
r=json.loads((w/'specs/manifest.json').read_text())[0];haz=[];lineage=[];d=w/'kernels/lineage';d.mkdir(exist_ok=True)
def path(v):
 p=v['spec'].split(':')[1]
 return None if p=='prod' else Path(p)
for v in r['variants']:
 p=path(v)
 if p is None:continue
 v['sha256']=sha(p);scan=hazscan.scan(p);scan['vmcnt_ordering_hits']=hazscan.vmscan(p)
 assert not scan['sites'] and not scan['vmcnt_ordering_hits'],(p,scan)
 haz.append(dict(label=v['label'],sha256=v['sha256'],audit=scan))
for wave in ['2x2','2x4','4x2']:
 prev=w/'kernels/big/generated'/f'w{wave}-base.s'
 for stage in ['base-fixed','lean-fixed','alpha']:
  q=w/'kernels/big/generated'/f'w{wave}-{stage}.s';df=d/f'w{wave}-{stage}.diff';df.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),q.read_text().splitlines(True),fromfile=str(prev),tofile=str(q))))
  lineage.append(dict(label=f'w{wave}_{stage}'.replace('-','_'),parent=str(prev),parent_sha256=sha(prev),output=str(q),output_sha256=sha(q),diff=str(df),generator_revision='0dc576dd7fc'))
  prev=q
(w/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n');(w/'specs/full-hazard-audit.json').write_text(json.dumps(haz,indent=2)+'\n');(w/'specs/source-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');print('FROZEN',len(haz))
