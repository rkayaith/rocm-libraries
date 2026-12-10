# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import os,time,json,statistics as st,subprocess as sp,sys
w=Path(__file__).resolve().parents[1];os.chdir(w);pid=int(sys.argv[1])
while Path('/proc',str(pid)).exists():time.sleep(5)
assert 'BATCH_DONE' in (w/'results/fused-tail-batch.log').read_text(),'tail timing batch did not complete'
r=json.loads((w/'specs/fused-tail.json').read_text())[0];ds=[]
for i in [1,2,3]:
 p=w/f'results/fused-tail-long-r{i}.json';g=json.loads(p.with_name(p.stem+'-gate.json').read_text());assert g['pass_'];ds.append(json.loads(p.read_text()))
base='fused_overlap_pack';winner=base;best=0
for n in ['fused_tail','fused_tail_w_nt','fused_tail_b_nt']:
 d=[q['timing'][n]['median_us']-q['timing'][base]['median_us'] for q in ds];med=st.median(d);spread=max(d)-min(d)
 if med<best and med<-spread:winner=n;best=med
print('SELECTED_FINAL',winner,best,flush=True)
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n2048chk-gpu7'
def inside(command):sp.run(['docker','exec',C,'bash','-c','source patches/env.sh; set -e; '+command],check=True)
inside('python drivers/build_final_chain.py '+winner+'; python drivers/scan_manifest.py specs/final-chain.json; python drivers/scan_manifest.py specs/repair-extended.json')
sp.run([sys.executable,'drivers/repair_batch.py','specs/repair-extended.json'],check=True)
for order in ['forward','reverse','random-load']:
 assert json.loads((w/f'results/extended-repair-{order}-gate.json').read_text())['pass_'],'extended repair rejection'
sp.run([sys.executable,'drivers/final_seed_batch.py','specs/final-chain.json'],check=True)
sp.run([sys.executable,'drivers/batch.py','specs/final-chain.json'],check=True)
inside('python drivers/build_final_route.py; python drivers/scan_manifest.py specs/final-route.json; python drivers/scan_manifest.py specs/final-route-negative.json')
sp.run([sys.executable,'drivers/final_route_batch.py','specs/final-route.json'],check=True)
sp.run([sys.executable,'drivers/final_route_batch.py','specs/final-route-negative.json'],check=True)
print('FINAL_VALIDATION_DONE',winner,flush=True)
