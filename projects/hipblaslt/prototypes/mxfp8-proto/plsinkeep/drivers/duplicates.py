# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Remove instruction-identical steps in code, retaining built paired audit controls."""
from pathlib import Path
import json,re,hashlib
W=Path(__file__).resolve().parents[1]
rows=json.loads((W/'specs/manifest.json').read_text());removed=json.loads((W/'specs/removed-rows.json').read_text())
def stream(v):
 s=(W/v['spec'].split(':')[1].removeprefix('/workspace/')).read_text();a=re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',s)
 if not a:return None
 s=s[a.start():s.index('/* ===== end ',a.start())]
 return '\n'.join(l.split('//')[0].strip() for l in s.splitlines() if re.match(r'^(s_|v_|ds_|buffer_)',l))+'\n'
for r in rows:
 prev=None;before=None;keep=[]
 for q in r['path_rows']:
  v=next(v for v in r['variants'] if v['label']==q['label']);seq=None if v['label']=='prod' else stream(v)
  if seq is not None and seq==prev:
   removed.append(dict(shape=r['shape'],label=v['label'],before_label=before,reason='After preserving fused NLL, PLR1, native SPREAD, aligned scale reads and inherited MIArchVgpr, this row has no additional executed instruction. No later step requires a separate row.',instruction_stream_sha256=hashlib.sha256(seq.encode()).hexdigest()))
   v['audit_control']=True;v['removed_label']=v['label'];new='removed_'+v['label']+'_control';v['spec']=v['spec'].replace(v['label']+'=',new+'=',1);v['label']=new
  else:keep.append(q);prev=seq;before=q['label']
 r['path_rows']=keep
 for v in r['variants']:
  if v.get('audit_control') and not v.get('removed_label'):v['removed_label']='lds_read_prefetch'
 for q in removed:
  if q['shape']==r['shape'] and q['label']=='lds_read_prefetch':q['before_label']='ring_step'
removed=list({(q['shape'],q['label']):q for q in removed}.values())
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'specs/removed-rows.json').write_text(json.dumps(removed,indent=2)+'\n')
print('REMOVED_DUPLICATES',len(removed))
