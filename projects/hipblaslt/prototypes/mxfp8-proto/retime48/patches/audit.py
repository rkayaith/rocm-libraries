# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit capture and all four timing-pass orders of the reported full-rotation tables."""
from pathlib import Path
import json
R=Path(__file__).resolve().parents[2]
groups={
 'm1152big': ['u1-8192_5120_1152','u2-8192_5120_1152','u3-8192_5120_1152','u1-16384_5120_1152','u2-16384_5120_1152','u3-16384_5120_1152','lo1-8192_5120_1152','lo2-8192_5120_1152','lo3-8192_5120_1152','lo1-16384_5120_1152','lo2-16384_5120_1152','lo3-16384_5120_1152'],
 'm1792n128': [f'{k}-r{i}' for k in ('full','rev','sub','loo') for i in (1,2,3)],
 'dec25600': [f'fin2-r{i}-n{n}' for n in (1,4) for i in (1,2,3)],
 'big8k': [f'chain{i}' for i in range(1,6)],
 'big16k': [f'ch{i}' for i in (4,5,6)],
 'm4096mid':[f'g{i}-{n}' for n in (512,2048) for i in (1,2,3)]}
finals={'m1152big':['c8_q','c16_q'],'m1792n128':['pq'],'dec25600':['regepi'],'big8k':['c4'],'big16k':['c10'],'m4096mid':['n6','m7']}
result=[]
for study,tags in groups.items():
    for tag in tags:
        p=R/study/'results'/f'{tag}.json'
        if not p.exists(): print('MISSING',p);continue
        r=json.loads(p.read_text()); order=r.get('order', list(r['timing']))
        # raw samples retain actual pass order (more authoritative than argv).
        raw=r.get('raw',[])
        passes=[list(x) for x in raw] or [order,order[::-1],order,order[::-1]]
        def after(o):return o[o.index('prod')+1] if 'prod' in o and o.index('prod')+1<len(o) else None
        successors=[after(o) for o in passes]
        item=dict(study=study,tag=tag,slots=r.get('slots'),order=order,prod_successors=successors,finals=finals[study],final_after_prod=any(x in finals[study] for x in successors),first_variant_after_prod=after(order))
        result.append(item)
(R/'retime48/specs/order-audit.json').write_text(json.dumps(result,indent=2)+'\n')
for study in groups:
    rr=[x for x in result if x['study']==study];print(study,'final-after-prod:',[(x['tag'],x['prod_successors']) for x in rr if x['final_after_prod']])
