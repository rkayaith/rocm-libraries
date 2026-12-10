# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Capture exactly one production FlyDSL invocation, including every GPU kernel."""
import sys,json
from pathlib import Path
sys.argv=['batch','specs/empty.json'];import batch
W=batch.W;out='results/cap/flydsl-count-ready-32_2048_5120';batch.wait_idle();host_capture=W.parent/'venv/captures'/Path(out).name
if not (host_capture/'caps').exists():
 env=dict(ASMLAB_T=32,ASMLAB_H1=2048,ASMLAB_H2=5120,ASMLAB_RE='.',RT_BUS='e5')
 ret,ss=batch.invoke(['bash','patches/capture.sh',out,'flydsl'],env,'results/flydsl-count.log');assert ret==0
caps=sorted((host_capture/'caps').glob('*/meta.json'));data=[json.loads(p.read_text()) for p in caps];assert data,data
record=dict(generated=1,hand=1,default=1,flydsl=len(data),flydsl_launches=data,method='LD_PRELOAD capture armed for one warmed production invocation with ASMLAB_RE=. to include every GPU kernel.')
(W/'results/kernel-counts.json').write_text(json.dumps(record,indent=2)+'\n');print('KERNEL_COUNTS',len(data),flush=True)
