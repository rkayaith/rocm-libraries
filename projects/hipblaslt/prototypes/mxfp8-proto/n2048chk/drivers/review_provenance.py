# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Pin lineage to the actual scanned parents without changing timed sources."""
from pathlib import Path
import json,hashlib,difflib,re
w=Path(__file__).resolve().parents[1];out=[];build_diffs={}
sha=lambda b:hashlib.sha256(b).hexdigest()
def before_scan(current,patch):
 lines=current.decode().splitlines(True);output=[];cursor=0;active=False
 for line in patch.splitlines(True):
  m=re.match(r'@@ -\d+(?:,\d+)? \+(\d+)(?:,\d+)? @@',line)
  if m:
   start=int(m[1])-1;assert start>=cursor;output.extend(lines[cursor:start]);cursor=start;active=True;continue
  if not active or line.startswith('\\'):continue
  assert line[:1] in [' ','+','-'],line
  if line[:1] in [' ','+']:assert lines[cursor]==line[1:];cursor+=1
  if line[:1] in [' ','-']:output.append(line[1:])
 output.extend(lines[cursor:]);return ''.join(output).encode()
names=['review-choice','review-entry-v2','review-chain','review-final-chain','review-strong','review-route','review-route-negative','review-route-v2','review-route-negative-v2']
for name in names:
 p=w/f'specs/{name}.json'
 if not p.exists():continue
 rows=json.loads(p.read_text());changes=[]
 for r in rows:
  for v in r['variants']:
   if v['label']=='prod' or not v.get('audit_parent'):continue
   source=w/v['spec'].split(':')[1].removeprefix('/workspace/');parent=w/v['audit_parent']
   assert sha(source.read_bytes())==v['sha256']
   actual=sha(parent.read_bytes())
   if actual==v['parent_sha256']:continue
   hazard=parent.with_suffix('.hazard.diff');assert hazard.is_file()
   data=before_scan(parent.read_bytes(),hazard.read_text());assert sha(data)==v['parent_sha256']
   snap=w/'results/review-provenance-epochs'/f'{parent.stem}-before-hazard.txt';snap.parent.mkdir(exist_ok=True);snap.write_bytes(data)
   delta=source.with_suffix('.diff');original=build_diffs.setdefault(str(source),delta.read_text())
   changes.append(dict(label=v['label'],parent_path=v['audit_parent'],build_parent_sha256=v['parent_sha256'],scanned_parent_sha256=actual,build_parent_snapshot=str(snap.relative_to(w)),original_build_diff=original,reason='The builder recorded its pre-scan parent; the scan inserted the same required terminal VALU-to-MFMA nop in both aligned direct-entry rows. Regenerate the lineage diff against the actual timed parent. Timed source SHA and instructions are unchanged.'))
   v.update(build_parent_sha256=v['parent_sha256'],parent_sha256=actual,build_parent_snapshot=str(snap.relative_to(w)))
   delta.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),source.read_text().splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(source.relative_to(w)))))
 p.write_text(json.dumps(rows,indent=2)+'\n');out.extend(dict(manifest=str(p.relative_to(w)),**q) for q in changes)
(w/'results/review-provenance-audit.json').write_text(json.dumps(dict(pass_=True,changes=out,timed_sources_changed=False),indent=2)+'\n')
print('REVIEW_PROVENANCE_PASS',len(out))
