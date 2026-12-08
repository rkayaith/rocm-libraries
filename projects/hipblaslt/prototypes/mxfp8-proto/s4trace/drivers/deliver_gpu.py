# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Serialize final selection, all-row paired measurement and actual-winner ATT collection."""
from pathlib import Path
import sys,time,subprocess as sp,json,shutil
w=Path(__file__).resolve().parents[1];pid=sys.argv[1]
while (Path('/proc')/pid).exists():time.sleep(5)
for name in ['output-vgpr','vector-advance','lds-output','token-reuse-order','native-orientation','lds-pipeline','native-reuse']:assert 'BATCH_DONE 1' in (w/('results/'+name+'-batch.log')).read_text(),name
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4trace'
def run(args,log):
 with (w/log).open('w') as f:sp.run(args,cwd=w,stdout=f,stderr=sp.STDOUT,check=True)
run(['docker','exec',C,'bash','-c','source patches/env.sh; python drivers/select_delivery.py'],'results/select-delivery.log')
run(['python3','drivers/batch.py','specs/final-manifest.json'],'results/delivery-batch.log')
r=json.loads((w/'specs/final-manifest.json').read_text())[0];cfg=next(v for v in r['variants'] if v['label']==r['final']);(w/'specs/final-profile-manifest.json').write_text(json.dumps(cfg,indent=2)+'\n')
for name in ['final-profiles','final-tile-alignment','final-trace-evidence.json']:
 p=w/'results'/name
 if p.exists():p.rename(p.with_name(name.replace('final','intermediate',1)))
old=w/'results/intermediate-profile-archives';old.mkdir(exist_ok=True)
for p in (w/'results/profile-archives').glob('final-*'):p.rename(old/p.name)
run(['python3','drivers/final_trace_host.py'],'results/final-profile-host.log')
run(['python3','drivers/align_tiles.py','results/final-profiles','results/final-tile-alignment',cfg['label'],'flydsl'],'results/final-alignment.log')
run(['python3','drivers/trace_evidence.py','.',cfg['label'],'final-tile-alignment'],'results/final-trace-evidence.log')
run(['python3','drivers/phase_summary.py','results/final-profiles','results/final-wave-phases.json'],'results/final-wave-phases.log')
isa=sorted((w/'results/final-tile-alignment').glob('flydsl-*-ISA.txt'))[0];shutil.copyfile(isa,w/'kernels/flydsl-full-ISA.txt')
for target,name in [(cfg['label'],'eight'),('flydsl','flydsl')]:run(['python3','drivers/archive_att.py','results/final-profiles/att-'+target+'-raw','results/profile-archives/final-att-'+name+'.tar.gz'],'results/final-archive-'+name+'.log')
run(['tar','-czf','results/profile-archives/final-tile-alignment.tar.gz','-C','results','final-tile-alignment'],'results/final-archive-alignment.log')
print('DELIVERY_GPU_DONE',cfg['label'],flush=True)
