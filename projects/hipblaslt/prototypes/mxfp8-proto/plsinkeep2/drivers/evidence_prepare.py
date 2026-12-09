# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib,difflib
W=Path('/workspace');r=next(r for r in json.loads((W/'specs/manifest.json').read_text()) if r['M']==25600);out=dict(r,id='evidence-'+r['shape'],variants=[]);pairs=[];audit=[]
for v,q in zip(r['variants'],r['path_rows']):
 if v['label']=='prod':continue
 label=v['label'];out['variants'].append(v)
 p=W/q['kernel_path'];s=p.read_text();diag=p.with_name(p.stem+'-diag.s')
 # Generic epilogue and plain NLL are forbidden for this eligible benchmark.
 pat=r'^(label_KEEP_Generic_\w+|label_KEEP_SpecializedGeneric|label_DoPostLoopStore|label_NLL_C[01]_PlainNLL|label_NGLL_C[01]_PlainNGLL):[^\n]*\n'
 d,n=re.subn(pat,lambda m:m[0]+'s_trap 2 // PLSKEEP_DIAGNOSTIC: forbidden generic store\n',s,flags=re.M);assert n>=2
 diag.write_text(d);diag.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),d.splitlines(True),fromfile=str(p.relative_to(W)),tofile=str(diag.relative_to(W)))))
 dv=dict(v,label='diag_'+label,spec=v['spec'].replace(label+'=','diag_'+label+'=',1).replace(str(p),str(diag)),sha256=hashlib.sha256(d.encode()).hexdigest());out['variants'].append(dv)
 old=W/'inputs'/(r['shape']+'-specialized_guarded_epilogue.s' if label in ['terminal_wait_trim','plain_output_store','cross_tile_lr','scalar_global_store','native_xcc8','native_xcc1','native_xcc4'] else p.name);ov=dict(v,label='frozen_'+label,spec=v['spec'].replace(label+'=','frozen_'+label+'=',1).replace(str(p),str(old)),sha256=hashlib.sha256(old.read_bytes()).hexdigest());out['variants'].append(ov)
 pairs += [label+'='+ov['label'],label+'='+dv['label']]
 audit.append(dict(label=label,source_sha256=v['sha256'],diagnostic_sha256=dv['sha256'],forbidden_generic_traps=n,frozen_sha256=ov['sha256']))
(W/'specs/evidence.json').write_text(json.dumps([out],indent=2)+'\n');(W/'specs/evidence-pairs.txt').write_text(','.join(pairs));(W/'results/diagnostic-static.json').write_text(json.dumps(audit,indent=2)+'\n')
