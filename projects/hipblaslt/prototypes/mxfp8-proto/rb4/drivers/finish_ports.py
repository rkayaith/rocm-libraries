# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,re,difflib,sys
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
rs=json.loads((W/'specs/manifest.json').read_text());ls=json.loads((W/'specs/lineage.json').read_text());audit=json.loads((W/'results/static.json').read_text())
for r in rs:
 ancestor=None;cfg=None
 for i,v in enumerate(r['variants']):
  if i==0:continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');rec=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label'])
  if rec.get('port')=='branch generation':ancestor=rec['output'];cfg=rec['config']
  if r['N']<=128 and r['M'] in [4096,5120] and r['N']!=32 or r['M']==5120 and r['N']==32:
   text=p.read_text()
   if '/* ===== m4096n128 fast path' in text or '/* ===== s5120 fast path' in text:
    # A hand-written path enters the shared branch epilogue without the
    # generated no-load-loop ownership flag initialized by dispatch.
    text=re.sub(r'^s_branch (label_Summation_End_\d+)',r's_mov_b32 s[sgprPostLoopFusedStore], 0 // rb4: shared epilogue must load its store arguments\ns_branch \1',text,flags=re.M)
    if text!=p.read_text():
     raw=p.with_name(p.stem+'-pre-epilogue-flag.s');raw.write_text(text);fix=hazscan.fix(raw,p);assert fix['remaining']==0;next(a for a in audit if a['shape']==r['shape'] and a['label']==v['label'])['epilogue_flag_fix']=fix
  v['sha256']=sha(p);rec['output_sha256']=sha(p)
  if ancestor:rec.update(generated_ancestor=ancestor,generator_config=cfg,generator_settings='branch defaults')
  if i>1:
   par=W/r['variants'][i-1]['spec'].split(':')[1].removeprefix('/workspace/');rec.update(parent=str(par.relative_to(W)),parent_sha256=sha(par));diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(par.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(par.relative_to(W)),tofile=str(p.relative_to(W)))));rec['diff']=str(diff.relative_to(W))
  next(a for a in audit if a['shape']==r['shape'] and a['label']==v['label'])['source_sha256']=sha(p)
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(ls,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(audit,indent=2)+'\n');print('PORTS_DONE')
