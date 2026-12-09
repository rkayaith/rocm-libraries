# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,os,json
sys.argv=['batch','specs/empty.json']
import batch
W=batch.W;r=json.loads((W/'specs/screen.json').read_text())[0];sh=r['shape'];cap='results/cap/hipbmm-'+sh
env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_REPEAT=20,RT_STRESS=300,RT_BUS='95')
batch.wait_idle()
if not (W/cap/'caps').exists():
 ret,ss=batch.invoke(['bash','patches/capture.sh',cap,'hipbmm'],env,'results/screen-capture.log');assert ret==0
specs=sum((['--v',v['spec']] for v in r['variants']),[])
v=next(v for v in r['variants'] if v['label']=='ring_step');parts=v['spec'].split(':');parts[0]='oldring='+parts[0].split('=')[1];parts[1]='/workspace/'+v['frozen_path'];specs+=['--v',':'.join(parts)]
env['RT_BITWISE_BASE']='ring_step=oldring'
batch.wait_idle();ret,ss=batch.invoke(['python','patches/rt.py','check',cap,'--out','results/screen.json',*specs],env,'results/screen.log');assert ret==0
print('SCREEN_PASS',flush=True)
