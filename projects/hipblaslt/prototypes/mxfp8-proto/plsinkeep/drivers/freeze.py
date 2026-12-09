# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json, shutil, copy, hashlib
W = Path(__file__).resolve().parents[1]
B = W.parent
tasks = [('sepopt','32_1280_4096'),('sepopt','32_1280_8192'),('split5998','32_2048_5120'),('split5998','128_1280_4096')]
chains, audit = [], []
for task, sh in tasks:
    P = B/task
    res = json.loads((P/'results.json').read_text())
    rr = next(r for r in res['shapes'] if r['shape']==sh)
    r = copy.deepcopy(next(r for r in json.loads((P/'specs/manifest.json').read_text()) if r['shape']==sh))
    descs = {q['label']:q for q in rr['rows']}
    r['path_rows'] = [q for q in r['path_rows'] if q['label'] in descs]
    for q in r['path_rows']:
        q['description'] = descs[q['label']]['description']
        q['produced_by'] = descs[q['label']]['produced_by']
    labels = {q['label'] for q in r['path_rows']}
    r['variants'] = [v for v in r['variants'] if v['label'] in labels]
    r.update(id='plsinkeep-'+sh, source_task=task, source_commit=res.get('kernel_commit'), source_rows=rr['rows'], orders=3, sustained_required=False)
    for v in r['variants']:
        q = next(q for q in r['path_rows'] if q['label']==v['label'])
        src = P/q['kernel_path']
        dst = W/'inputs'/task/q['kernel_path']
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(src,dst)
        out = W/'kernels'/f'{sh}-{v["label"]}{src.suffix}'
        shutil.copyfile(src,out)
        v['sha256'] = hashlib.sha256(out.read_bytes()).hexdigest()
        q['kernel_path'] = str(out.relative_to(W))
        v['parent_sha256'] = v['sha256']
        v['frozen_path'] = str(dst.relative_to(W))
        if v['label'] != 'prod':
            parts = v['spec'].split(':'); parts[1] = '/workspace/'+str(out.relative_to(W)); v['spec'] = ':'.join(parts)
        audit.append(dict(shape=sh,label=v['label'],source_task=task,source_commit=r['source_commit'],source_path=str(src),sha256=v['sha256']))
    chains.append(r)
(W/'specs/frozen-manifest.json').write_text(json.dumps(chains,indent=2)+'\n')
(W/'input-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
for n in ['start.sh','batch.py','stop.py','hazscan.py']:
    s = (B/'sepopt/drivers'/n).read_text().replace('sepopt','plsinkeep').replace('assert GPU in [5,6,7]', 'assert GPU == 5')
    (W/'drivers'/n).write_text(s)
print('FROZEN', [(r['shape'],len(r['path_rows'])) for r in chains])
