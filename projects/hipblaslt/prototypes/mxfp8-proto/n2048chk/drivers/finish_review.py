# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Select a source-pinned final from one paired chain and validate it afresh."""
from pathlib import Path
import json,statistics as st,subprocess as sp,sys,time,os,copy,hashlib
w=Path(__file__).resolve().parents[1];os.chdir(w)
while Path('/proc',sys.argv[1]).exists():time.sleep(5)
assert 'BATCH_DONE' in (w/'results/review-chain-batch.log').read_text()
r=json.loads((w/'specs/review-chain.json').read_text())[0];ds=[]
for i in [1,2,3]:
 p=w/f'results/review-chain-long-r{i}.json';d=json.loads(p.read_text());assert json.loads(p.with_name(p.stem+'-gate.json').read_text())['pass_'];ds.append(d)
median=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
winner=min(r['final_candidates'],key=median)
direct=min([n for n in r['final_candidates'] if n.startswith('direct_entry')],key=median)
assert median(winner)<median('flydsl')
r.update(final=winner,path_rows=r['path_options'][winner],fused_tail=winner.startswith('fused_tail'))
(w/'specs/review-chain.json').write_text(json.dumps([r],indent=2)+'\n')
pool={v['label']:v for v in r['variants']};core=list(dict.fromkeys([winner,'fused_tail_byte',direct,'fused_tail']))
record=dict(final=winner,direct_candidate=direct,core_candidates=core,medians_us={n:median(n) for n in r['final_candidates']+['flydsl']},selection='Minimum of the three paired-order medians; every candidate is source-pinned and fully short-validated in the same chain set.')
(w/'results/review-selection.json').write_text(json.dumps(record,indent=2)+'\n');print('REVIEW_SELECTED',record,flush=True)
strong=copy.deepcopy(r);strong.update(id='review-strong',path_rows=[],variants=[pool[n] for n in core]);(w/'specs/review-strong.json').write_text(json.dumps([strong],indent=2)+'\n')
x=(w/'drivers/race_batch.py').read_text().replace("'race-forward'","'review-final-forward'").replace("'race-reverse'","'review-final-reverse'").replace("'race-random-load'","'review-final-random-load'").replace('1000,10000','3000,50000')
(w/'drivers/review_strong_batch.py').write_text(x)
x=(w/'drivers/final_seed_batch.py').read_text().replace("name=f'final-seed{seed}'","name=f'review-final-seed{seed}'");(w/'drivers/review_seed_batch.py').write_text(x)
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n2048chk-gpu7'
sp.run(['docker','exec',C,'bash','-c','source patches/env.sh; python drivers/review_live_state.py'],check=True)
sp.run([sys.executable,'drivers/review_strong_batch.py','specs/review-strong.json'],check=True)
for order in ['forward','reverse','random-load']:assert json.loads((w/f'results/extended-review-final-{order}-gate.json').read_text())['pass_']
sp.run([sys.executable,'drivers/review_seed_batch.py','specs/review-chain.json'],check=True)
sp.run(['docker','exec',C,'bash','-c','source patches/env.sh; set -e; python drivers/build_review_route_v2.py; python drivers/scan_manifest.py specs/review-route-v2.json; python drivers/scan_manifest.py specs/review-route-negative-v2.json'],check=True)
sp.run([sys.executable,'drivers/review_route_batch.py','specs/review-route-v2.json'],check=True)
sp.run([sys.executable,'drivers/review_route_batch.py','specs/review-route-negative-v2.json'],check=True)
pos=json.loads((w/'results/extended-review-route-v2-gate.json').read_text());assert pos['pass_']
neg=json.loads((w/'results/extended-review-route-negative-v2.json').read_text());ng=json.loads((w/'results/extended-review-route-negative-v2-gate.json').read_text());assert ng['returncode']==0 and ng['foreign_vram_max']==0 and ng['foreign_gfx_ns_growth']==0 and not neg['check']['negative_route_guard']['ok']
with (w/'results/review-route-v2-batch.log').open('a') as f:f.write('REVIEW_ROUTE_V2_VALIDATION_DONE\n')
print('REVIEW_VALIDATION_DONE',winner,flush=True)
