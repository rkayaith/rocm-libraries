# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json
W=Path(__file__).resolve().parents[1]
p=W/'drivers/batch.py';exec(compile(p.read_text().split('for r in rows:')[0],str(p),'exec'))
for r in rows:
 sh=r['shape'];cap='results/cap/hipbmm-'+sh;env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_BUS='75',RT_REPEAT=20,RT_STRESS=300,HSA_COREDUMP_PATTERN='/venv/plsin2-gpucore.%p.gpu')
 wait_idle()
 if sp.run(['docker','exec',C,'test','-d',cap+'/caps']).returncode:
  ret,_=invoke(['bash','patches/capture.sh',cap,'hipbmm'],env,'results/capture-'+sh+'.log');assert ret==0
 for label in [r['variants'][2]['label'],'raw_rolled_generic']:
  v=next(v for v in r['variants'] if v['label']==label);wait_idle();out=f'results/probe-{sh}-{label}.json'
  ret,_=invoke(['python','patches/rt.py','check',cap,'--out',out,'--v',v['spec']],dict(env,RT_GUARD='X,SX,W,SW:0'),out.replace('.json','.log'))
  print('PROBE',sh,label,ret,flush=True)
