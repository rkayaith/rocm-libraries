# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Nontrapping fused-route diagnostics: terminate if a full tile enters generic store."""
from pathlib import Path
import json,re,copy,hashlib,difflib
W=Path(__file__).resolve().parents[1]
for n in [512,2048]:
 r=copy.deepcopy(json.loads((W/f'specs/final{n}-manifest.json').read_text())[0]);vv=[];audit=[]
 for v in r['variants']:
  if v['label']=='prod' or v['label'] not in {q['label'] for q in r['path_rows']} or n==512 and v['label']!='initm512_tuned':continue
  q=next(q for q in r['path_rows'] if q['label']==v['label']);src=W/q['kernel_path'];s=src.read_text();sites=[]
  labels=re.findall(r'^(label_NLL_C[01]_PlainNLL|label_DoPostLoopStore):',s,re.M)
  if 'label_PLSKEEP_Fused_Loop:' in s:labels+=['label_Summation_End_26']
  for i,l in enumerate(labels):
   guard='s_endpgm\n' if n==512 else f's_cmp_lt_u32 s3, 21\ns_cbranch_scc0 label_DiagAllowEdge_{i}\ns_endpgm\nlabel_DiagAllowEdge_{i}:\n'
   s=s.replace(l+':\n',l+':\n/* Diagnostic: full-tile generic route must never execute. */\n'+guard,1);sites.append(l)
  assert sites
  dst=W/'kernels/diagnostic'/src.name;dst.parent.mkdir(exist_ok=True);dst.write_text(s);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),s.splitlines(True),fromfile=str(src),tofile=str(dst))))
  dv=dict(v,label='diag_'+v['label'],spec='diag_'+v['label']+'='+v['spec'].split('=',1)[1].replace('/workspace/'+q['kernel_path'],'/workspace/'+str(dst.relative_to(W))),sha256=hashlib.sha256(dst.read_bytes()).hexdigest());vv+=[v,dv]
  audit.append(dict(label=v['label'],source_sha256=v['sha256'],diagnostic_sha256=dv['sha256'],path=str(dst.relative_to(W)),sites=sites,method='nontrapping s_endpgm on generic full-tile route; partial N tiles allowed'))
 r['variants']=vv;(W/f'specs/diagnostic{n}.json').write_text(json.dumps([r],indent=2)+'\n');(W/f'specs/diagnostic{n}-audit.json').write_text(json.dumps(audit,indent=2)+'\n');(W/f'specs/diagnostic{n}-pairs.txt').write_text(','.join('diag_'+v['label']+'='+v['label'] for v in vv[::2]))
