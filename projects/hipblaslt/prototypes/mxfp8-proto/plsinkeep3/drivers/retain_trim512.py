# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Restore the independently measured residual trim throughout the final N512 chain."""
from pathlib import Path
import json,copy,re,hashlib
import native,removal
W=native.W;sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
r=json.loads((W/'specs/n512-manifest.json').read_text())[0];r['variants']=[v for v in r['variants'] if v['label']!='audit_trim']
parent=next(q for q in json.loads((W/'specs/parent-manifest.json').read_text()) if q['N']==512)
q=copy.deepcopy(next(q for q in parent['path_rows'] if q['label']=='b512_c16'));q['description']='epilogue-trim: shorter scalar output-address setup and conversion/store waits in the no-split lean store; basic PLR, native GR spread and aligned scales already preserved; parent has no fused NLL arm'
a=next(i for i,q in enumerate(r['path_rows']) if q['label']=='b512_c14')+1;r['path_rows'].insert(a,q)
v=copy.deepcopy(next(v for v in parent['variants'] if v['label']=='b512_c16'));v['sha256']=sha(W/q['kernel_path']);r['variants'].append(v)
for q in r['path_rows'][a+1:]:
 f=W/q['kernel_path'];f.write_text(native.align512(native.spread512((W/'inputs/original-kernels'/f.name).read_text())))
 next(v for v in r['variants'] if v['label']==q['label'])['sha256']=sha(f)
f=W/'kernels/audit/512-aligned-reapply.s';f.write_text(native.align512(native.spread512((W/'inputs/original-kernels/512_5120_1152-b512_c18.s').read_text())))
v=next(v for v in r['variants'] if v['label']=='audit_aligned');v['sha256']=sha(f)
f=W/'kernels/audit/512-compact-reapply.s';f.write_text(native.align512(native.spread512((W/'inputs/original-kernels/512_5120_1152-cont512_w5c.s').read_text())))
v=next(v for v in r['variants'] if v['label']=='audit_compact');v['sha256']=sha(f)
r['bitwise_pairs']=[p for p in r['bitwise_pairs'] if not p.startswith('audit_trim=')];r['id']='plsinkeep3-complete512v3';r['native_removed'].pop('b512_c16',None)
for f in ['n512-manifest.json','final512-audit-manifest.json']:(W/'specs'/f).write_text(json.dumps([r],indent=2)+'\n')
for f in ['final-manifest.json','gpu7.json']:(W/'specs'/f).write_text(json.dumps([r]+json.loads((W/'specs/n2048-manifest.json').read_text()),indent=2)+'\n')
# Every current row has a frozen comparison, including the newly retained trim.
m=copy.deepcopy(r);m['variants']=[];pairs=[]
for v in r['variants']:
 if v['label']=='prod' or v['label'].startswith('audit_'):continue
 src=W/v['spec'].split(':')[1].removeprefix('/workspace/');dst=W/'inputs/original-kernels'/src.name
 dv=dict(v,label='frozen_'+v['label'],spec='frozen_'+v['label']+'='+v['spec'].split('=',1)[1].replace('/workspace/'+str(src.relative_to(W)),'/workspace/'+str(dst.relative_to(W))),sha256=sha(dst));m['variants']+=[v,dv];pairs.append(v['label']+'='+dv['label'])
(W/'specs/evidence512.json').write_text(json.dumps([m],indent=2)+'\n');(W/'specs/evidence512-pairs.txt').write_text(','.join(pairs))
print('RETAINED_TRIM',len(r['path_rows']),len(r['variants']))
