# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
W=Path(__file__).resolve().parents[1];sha=lambda s:hashlib.sha256(s.encode()).hexdigest();changed=[]
for mn,ln in [('manifest.json','lineage.json'),('small-manifest.json','small-lineage.json')]:
 p=W/'specs'/mn;rows=json.loads(p.read_text());lp=W/'specs'/ln;lineage=json.loads(lp.read_text())
 for r in rows:
  for v in r['variants']:
   if v['label']=='prod':continue
   q=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=q.read_text();a=s.find('/* ===== ');b=s.find('/* ===== end ',a);f=s[a:b]
   if 'generated A DTL offsets' in f and 'cs=1' in f and 'sp=0' in f and r['N']==32:
    new=s.replace('v_add_u32 v13, 0x1000, v13 // compact MXSA LR offset','v_add_u32 v13, 0x4000, v13 // regw: compact MXSA panel in unused expanded-scale region').replace('s_add_u32 m0, s94, 0x1000','s_add_u32 m0, s94, 0x4000')
    if new==s:continue
    q.write_text(new);v['sha256']=sha(new);changed.append(dict(shape=r['shape'],label=v['label'],before_sha256=sha(s),after_sha256=sha(new),reason='Compact panel at 0x1000 overlapped stage-0 A weights. Relocate to unused expanded-MXSA region 0x4000; unchanged global data and MFMA semantics.'))
  prev=None
  for v in r['variants']:
   if v['label']=='prod':continue
   q=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=q.read_text();rec=next(x for x in lineage if x['shape']==r['shape'] and x['label']==v['label']);rec['sha256']=sha(s)
   if prev and v['label'] in {x['label'] for x in r['path_rows']}:
    rec['parent_sha256']=sha(prev);q.with_suffix('.diff').write_text(''.join(difflib.unified_diff(prev.splitlines(True),s.splitlines(True),fromfile='previous',tofile=q.name)))
   if v['label'] in {x['label'] for x in r['path_rows']}:prev=s
 p.write_text(json.dumps(rows,indent=2)+'\n');lp.write_text(json.dumps(lineage,indent=2)+'\n')
(W/'specs/panel-repair.json').write_text(json.dumps(changed,indent=2)+'\n');print('PANEL_REPAIR',len(changed))
