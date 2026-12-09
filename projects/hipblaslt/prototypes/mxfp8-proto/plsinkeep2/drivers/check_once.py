# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,os,subprocess as sp,time
W=Path('/dev/shm/rkayaith-plsinkeep2-20261209/workspace');os.chdir(W);sys.argv=[str(W/'drivers/full.py'),'6'];src=(W/'drivers/full.py').read_text();exec(src[:src.index('for r in rows:')])
r=rows[0];vs=r['variants'][2:8];arg=[]
for v in vs:
 arg+=['--v',v['spec']]
env=dict(ASMLAB_T=32,ASMLAB_H1=6144,ASMLAB_H2=25600,RT_XROT=1,RT_SLOTS=4,RT_REPEAT=1,RT_STRESS=1,RT_DUMP_OUT=1)
wait_idle();ret,snaps=invoke(['python','patches/rt_dump.py','check','results/cap/hipbmm-32_6144_25600','--out','results/dump-check.json',*arg],env,'results/dump-check.log');print('CHECK_RC',ret)
