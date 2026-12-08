# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,shutil,hashlib
W=Path(__file__).resolve().parents[1];B=W.parent;P=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto'
for n in ['inputs','specs','results','kernels']:(W/n).mkdir(exist_ok=True)
shutil.copytree(B/'mi355gen/generator',W/'generator',dirs_exist_ok=True)
shutil.copy(B/'mi355gen/specs/generator-source-audit.json',W/'specs/generator-source-audit.json')
shutil.copy(B/'s4w1x2/specs/m4096n32k1280-config.json',W/'specs/base-config.json')
shapes=[];jobs=[]
for task in ['mi355prep','s4w1x2','mi355gen','s4large2']:
 d=json.loads((B/task/'results.json').read_text())
 for s in d['shapes']:
  if task=='mi355gen' and (s['M'],s['N'])!=(5120,16384):continue
  if task=='s4w1x2' and s['M']==5120:continue
  z=dict(task=task,M=s['M'],N=s['N'],K=s['K'],rows=[])
  for i,r in enumerate(s.get('rows',s.get('chain',[]))):
   if r['label']=='flydsl':continue
   row=dict(r);row['id']=f'{task}-{s["M"]}-{s["N"]}-{r["label"]}';url=r.get('kernel_url',r.get('kernel_link'));rel=url.split('/mxfp8-proto/'+task+'/')[-1];p=B/task/rel
   assert p.is_file(),p
   row['timed_kernel_url']=url;row['timed_source']=f'inputs/{row["id"]}{p.suffix}';shutil.copy(p,W/row['timed_source'])
   row['timed_sha256']=hashlib.sha256(p.read_bytes()).hexdigest();row['generated']=not 'hand' in r['produced_by']
   if row['generated']:
    row['capture_backed']=('cap=' in r.get('source_spec','') and 'prod:0:0' in r.get('source_spec',''))
    if task=='s4w1x2' and r['label']=='tuned':
     c=B/task/f'specs/m{s["M"]}n{s["N"]}k{s["K"]}-config.json';row['exact_config']=f'specs/{row["id"]}-config.json';shutil.copy(c,W/row['exact_config'])
    elif r['label']=='regen4_dtl':
     c=B/'casefix/kernels'/('largen1' if s['M']==5120 else 'largen2')/'generated/regen4-dtl-config.json';row['exact_config']=f'specs/{row["id"]}-config.json';shutil.copy(c,W/row['exact_config'])
     state=c.with_name('regen4-dtl-state.json');row['historical_state']=f'specs/{row["id"]}-historical-state.json';shutil.copy(state,W/row['historical_state'])
    jobs.append({**row,'M':s['M'],'N':s['N'],'K':s['K'],'task':task})
   z['rows'].append(row)
  shapes.append(z)
(W/'specs/chain-inventory.json').write_text(json.dumps(shapes,indent=2)+'\n');(W/'specs/jobs.json').write_text(json.dumps(jobs,indent=2)+'\n')
# Preserve the original YAML sources used by the named/captured tuning rows.
for rel in ['m32/asm-base.yaml','m4096n128/cfg/ga2d256n4.yaml','m4096n128/cfg/gb2d256n4.yaml','s5120/s5120/cfg/w2.yaml','s5120/s5120/cfg/sweep.yaml','n2048/cfg/f128.yaml','s25600/cfg/sweep.yaml','m512/tile48/t48.yaml']:
 q=W/'inputs/config-yaml'/rel;q.parent.mkdir(parents=True,exist_ok=True);shutil.copy(P/rel,q)
print('inventory',len(shapes),'shapes',len(jobs),'generated rows',sum(len(s['rows']) for s in shapes),'total rows')
