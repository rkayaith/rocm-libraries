from pathlib import Path
import json,copy,hashlib,difflib
W=Path(__file__).resolve().parents[1];B=W.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
chains=[];audit=[]
for task,shape in [('unbundle2','128_5120_1152'),('sepopt','32_5120_1152'),('sepopt','32_5120_1792')]:
 p=B/task;r=copy.deepcopy(next(r for r in json.loads((p/'specs/manifest.json').read_text()) if r['shape']==shape));res=json.loads((p/'results.json').read_text());r['id']='splitkkeep-'+shape
 for v in r['variants']:
  src=p/next(q['kernel_path'] for q in r['path_rows'] if q['label']==v['label']);rel=Path('kernels')/(shape+'-'+v['label']+src.suffix);dst=W/rel;dst.write_bytes(src.read_bytes());inp=W/'inputs'/dst.name;inp.write_bytes(src.read_bytes());audit.append(dict(shape=shape,label=v['label'],source_task=task,source_commit=res['kernel_commit'],source_path=str(src),source_sha256=sha(src),output_path=str(rel)))
  v['sha256']=sha(dst)
  if v['label']!='prod':z=v['spec'].split(':');z[1]='/workspace/'+str(rel);v['spec']=':'.join(z)
  next(q for q in r['path_rows'] if q['label']==v['label'])['kernel_path']=str(rel)
 r['source_task']=task;r['source_commit']=res['kernel_commit'];chains.append(r)
(W/'input-audit.json').write_text(json.dumps(audit,indent=2)+'\n');(W/'specs/frozen.json').write_text(json.dumps(chains,indent=2)+'\n')
