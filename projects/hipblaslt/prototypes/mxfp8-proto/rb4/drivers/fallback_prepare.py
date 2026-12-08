# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib,re,difflib
W=Path(__file__).resolve().parents[1];B=W.parent
s=(W/'drivers/prepare.py').read_text();a=s.index('def graft(');b=s.index('out=[];lineage=[]',a);exec(s[a:b])
rs=json.loads((W/'current-ports/specs/manifest.json').read_text());rs=[r for r in rs if r['N']<=128]
for r in rs[:2]:
 original=next(x for x in json.loads((B/'unbundle/results.json').read_text())['shapes'] if x['shape']==r['shape']);base_label=original['rows'][2]['label'];ident=f'mi355prep-{r["M"]}-{r["N"]}-{base_label}';parent=B/'branchgen/kernels'/ident/'kernel.s';newbase=parent.read_text()
 for i,v in enumerate(r['variants'][3:],3):
  old=(B/'unbundle'/original['rows'][i]['kernel_path']).read_text();new=graft(old,newbase,r['M'],r['N']);new=re.sub(r'^s_mov_b32 s\[sgprPostLoopFusedStore\].*\n','',new,flags=re.M)
  p=W/'fallback/kernels'/f'{r["shape"]}-{v["label"]}.s';p.parent.mkdir(parents=True,exist_ok=True);p.write_text(new)
 q=W/'fallback/kernels'/f'{r["shape"]}-generated-parent-plsin0.s';q.write_text(newbase);cfg=json.loads((W/'specs'/f'{r["shape"]}-{base_label}-config.json').read_text());cfg['PostLoopStoreInNll']=False;c=W/'fallback/specs'/f'{r["shape"]}-fallback-config.json';c.parent.mkdir(parents=True,exist_ok=True);c.write_text(json.dumps(cfg,indent=2)+'\n')
print('PREPARED_PLSIN0_HAND_ROWS')
