# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Record immediate predecessor diffs and exact source hashes for every new chain step."""
from pathlib import Path
import hashlib,difflib,json
w=Path(__file__).resolve().parents[1];out=[];dr=w/'kernels/lineage';dr.mkdir(exist_ok=True)
def path(spec):
 p=spec.split('=',1)[1].split(':')[1]
 if p=='prod':return None
 return w/p[len('/workspace/'):] if p.startswith('/workspace/') else w/'transfer/prototypes'/p[len('/prototypes/'):]
def one(name,p,q,extra):
 assert p.exists() and q.exists(),(p,q)
 df=dr/(name+'.diff');df.write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),q.read_text().splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(q.relative_to(w)))))
 return dict(name=name,parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(q.relative_to(w)),output_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),diff=str(df.relative_to(w)),**extra)
for r in json.loads((w/'specs/complete-manifest.json').read_text()):
 vs={x['label']:x for x in r['variants']};prev=w/'kernels/generated/m1152n32k5120/kernel.s';oldspec=None
 for name in r['new_chain']:
  q=path(vs[name]['spec']);rec=one(f"m{r['M']}-{name}",prev,q,dict(generator_ancestor='0dc576dd7fc',launch_before=oldspec,launch_after=vs[name]['spec'],status='accepted complete validation and three paired orders'))
  out.append(rec);prev=q;oldspec=vs[name]['spec']
(w/'specs/source-lineage.json').write_text(json.dumps(out,indent=2)+'\n')
print('LINEAGE',len(out))
